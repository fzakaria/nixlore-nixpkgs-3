From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dotnet-sdk: add workload data generator
Date: Sun, 08 Mar 2026 21:25:30 +0000
Message-ID: <498033.patch.657a138b5dab@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033/commits/657a138b5dabadfb03adc02f9fae567ba1a8ca59
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/generate-workload-data.py          | 420 ++++++++++++++++++
 .../compilers/dotnet/tests/test-resolver.py   |  70 +++
 .../compilers/dotnet/tests/test-workloads.py  | 168 +++++++
 .../compilers/dotnet/update-workloads.sh      |  16 +
 .../workload-manifest-resolver/Program.cs     |  35 ++
 .../WorkloadManifestResolver.csproj           |  16 +
 .../workload-manifest-resolver/default.nix    |  28 ++
 .../workload-manifest-resolver/sdks.nix       |  22 +
 8 files changed, 775 insertions(+)
 create mode 100644 pkgs/development/compilers/dotnet/generate-workload-data.py
 create mode 100644 pkgs/development/compilers/dotnet/tests/test-resolver.py
 create mode 100644 pkgs/development/compilers/dotnet/tests/test-workloads.py
 create mode 100755 pkgs/development/compilers/dotnet/update-workloads.sh
 create mode 100644 pkgs/development/compilers/dotnet/workload-manifest-resolver/Program.cs
 create mode 100644 pkgs/development/compilers/dotnet/workload-manifest-resolver/WorkloadManifestResolver.csproj
 create mode 100644 pkgs/development/compilers/dotnet/workload-manifest-resolver/default.nix
 create mode 100644 pkgs/development/compilers/dotnet/workload-manifest-resolver/sdks.nix

diff --git a/pkgs/development/compilers/dotnet/generate-workload-data.py b/pkgs/development/compilers/dotnet/generate-workload-data.py
new file mode 100644
index 000000000000..bff514e3d1a1
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/generate-workload-data.py
@@ -0,0 +1,420 @@
+#!/usr/bin/env python3
+"""
+Generate workload pack data (Nix expressions) from SDK workload manifests.
+
+Usage:
+  python3 generate-workload-data.py <major.minor>
+
+Example:
+  python3 generate-workload-data.py 10.0
+
+The script builds the binary SDK for the given .NET version from nixpkgs
+(using the current checkout) and reads its bundled workload manifests.
+
+Generates data for all non-abstract workloads, resolved for all supported
+RIDs (linux-x64, linux-arm64, osx-arm64).
+"""
+
+import base64
+import functools
+import json
+import hashlib
+import os
+import re
+import subprocess
+import sys
+import tempfile
+import time
+import urllib.error
+import urllib.request
+from pathlib import Path
+
+
+def parse_manifest(path: Path) -> dict:
+    """Parse a WorkloadManifest.json with comments and trailing commas."""
+    text = path.read_text()
+    # Remove single-line comments
+    text = re.sub(r"//[^\n]*", "", text)
+    # Remove multi-line comments
+    text = re.sub(r"/\*.*?\*/", "", text, flags=re.DOTALL)
+    # Remove trailing commas before } or ]
+    text = re.sub(r",(\s*[}\]])", r"\1", text)
+    return json.loads(text)
+
+
+def load_selected_manifests(selection: dict) -> dict:
+    """Read only the manifest versions selected by the SDK's resolver."""
+    catalog = {}
+    for entry in selection["manifests"]:
+        if not all(isinstance(entry.get(key), str) and entry[key]
+                   for key in ("id", "path", "featureBand", "version")):
+            raise ValueError(f"Invalid resolver manifest: {entry!r}")
+        manifest_id = entry["id"].lower()
+        if manifest_id in catalog:
+            raise ValueError(f"Duplicate manifest from resolver: {manifest_id}")
+        manifest = parse_manifest(Path(entry["path"]))
+        catalog[manifest_id] = {
+            "featureBand": entry["featureBand"],
+            "version": entry["version"],
+            "workloads": manifest.get("workloads", {}),
+            "packs": manifest.get("packs", {}),
+        }
+    return catalog
+
+
+def check_catalog_compatibility(first_name: str, first: dict, name: str, catalog: dict):
+    differences = [
+        manifest_id for manifest_id in sorted(first.keys() | catalog.keys())
+        if first.get(manifest_id) != catalog.get(manifest_id)
+    ]
+    if differences:
+        raise RuntimeError(
+            f"Incompatible workload catalogs for {first_name} and {name}: "
+            + ", ".join(differences)
+            + ". Shared workload data cannot be generated for these SDKs."
+        )
+
+
+RID_GRAPH = {
+    "linux-x64": ["linux", "unix", "any"],
+    "linux-arm64": ["linux", "unix", "any"],
+    "linux-musl-x64": ["linux-musl", "linux", "unix", "any"],
+    "linux-musl-arm64": ["linux-musl", "linux", "unix", "any"],
+    "osx-x64": ["osx", "unix", "any"],
+    "osx-arm64": ["osx", "unix", "any"],
+    "win-x64": ["win", "any"],
+    "win-arm64": ["win", "any"],
+    "win-x86": ["win", "any"],
+}
+
+
+def resolve_rid(alias_to: dict, host_rid: str) -> str | None:
+    """Resolve an alias-to mapping for a host RID using the RID graph."""
+    if host_rid in alias_to:
+        return alias_to[host_rid]
+    for parent_rid in RID_GRAPH.get(host_rid, []):
+        if parent_rid in alias_to:
+            return alias_to[parent_rid]
+    return None
+
+
+def resolve_workload_packs(
+    workload_id: str,
+    workloads: dict,
+    packs: dict,
+    host_rid: str,
+    visited: set | None = None,
+) -> list[dict]:
+    """Resolve all packs for a workload, following extends transitively."""
+    if visited is None:
+        visited = set()
+    if workload_id in visited:
+        return []
+    visited.add(workload_id)
+
+    wdef = workloads.get(workload_id)
+    if wdef is None:
+        raise RuntimeError(f"Required workload {workload_id!r} not found for {host_rid}")
+
+    # Check platform restriction
+    platforms = wdef.get("platforms", [])
+    if platforms and host_rid not in platforms:
+        return []
+
+    result = []
+
+    # Resolve extends first
+    for base_id in wdef.get("extends", []):
+        result.extend(
+            resolve_workload_packs(base_id, workloads, packs, host_rid, visited)
+        )
+
+    # Then this workload's own packs
+    for pack_id in wdef.get("packs", []):
+        pdef = packs.get(pack_id)
+        if pdef is None:
+            raise RuntimeError(
+                f"Required pack {pack_id!r} not found for workload {workload_id!r} on {host_rid}"
+            )
+
+        version = pdef["version"]
+        kind = pdef.get("kind", "library")
+
+        alias_to = pdef.get("alias-to")
+        if alias_to:
+            nuget_id = resolve_rid(alias_to, host_rid)
+            if nuget_id is None:
+                # Pack not available on this platform
+                continue
+        else:
+            nuget_id = pack_id
+
+        result.append(
+            {
+                "packId": pack_id,
+                "nugetId": nuget_id,
+                "version": version,
+                "kind": kind.lower(),
+            }
+        )
+
+    # Deduplicate by nugetId+version
+    seen = set()
+    deduped = []
+    for p in result:
+        key = (p["nugetId"], p["version"])
+        if key not in seen:
+            seen.add(key)
+            deduped.append(p)
+
+    return deduped
+
+
+@functools.cache
+def nuget_package_base_url() -> str:
+    with urllib.request.urlopen("https://api.nuget.org/v3/index.json", timeout=30) as response:
+        resources = json.load(response)["resources"]
+    for resource in resources:
+        if resource["@type"] == "PackageBaseAddress/3.0.0":
+            return resource["@id"].rstrip("/")
+    raise RuntimeError("NuGet service index has no PackageBaseAddress/3.0.0 resource")
+
+
+@functools.cache
+def fetch_nuget_hash(nuget_id: str, version: str, retries: int = 3, timeout: int = 30) -> str:
+    """Fetch a required NuGet package and compute its SRI hash."""
+    package_id = nuget_id.lower()
+    package_version = version.lower()
+    url = f"{nuget_package_base_url()}/{package_id}/{package_version}/{package_id}.{package_version}.nupkg"
+    print(f"  Fetching {nuget_id} {version}...", file=sys.stderr)
+    req = urllib.request.Request(
+        url, headers={"User-Agent": "nixpkgs-workload-gen/1.0"}
+    )
+    for attempt in range(1, retries + 1):
+        try:
+            # Match binary/update.sh's fast path, with a content-hash fallback.
+            head = urllib.request.Request(url, headers=req.headers, method="HEAD")
+            with urllib.request.urlopen(head, timeout=timeout) as response:
+                encoded = response.headers.get("x-ms-meta-sha512")
+                if encoded:
+                    if len(base64.b64decode(encoded, validate=True)) != 64:
+                        raise ValueError(f"Invalid NuGet SHA-512 metadata for {nuget_id} {version}")
+                    return "sha512-" + encoded
+            with urllib.request.urlopen(req, timeout=timeout) as resp:
+                digest = hashlib.file_digest(resp, "sha512").digest()
+            break
+        except urllib.error.HTTPError as e:
+            e.close()
+            if e.code == 404:
+                raise RuntimeError(
+                    f"Required package {nuget_id} {version} unavailable (HTTP 404): {url}"
+                ) from e
+            if attempt < retries:
+                print(f"  Retrying ({attempt}/{retries}) after HTTP {e.code}...", file=sys.stderr)
+                time.sleep(2 ** attempt)
+                continue
+            raise
+        except (urllib.error.URLError, TimeoutError):
+            if attempt < retries:
+                print(f"  Retrying ({attempt}/{retries}) after network error...", file=sys.stderr)
+                time.sleep(2 ** attempt)
+                continue
+            raise
+    sri = "sha512-" + base64.b64encode(digest).decode()
+    return sri
+
+
+SUPPORTED_RIDS = ["linux-x64", "linux-arm64", "osx-arm64"]
+
+
+def generate_nix(
+    workload_ids: list[str],
+    workloads: dict,
+    packs: dict,
+    band: str,
+    manifest_versions: dict | None = None,
+    feature_bands: dict | None = None,
+) -> str:
+    """Generate a Nix expression for workload packs across all supported RIDs."""
+    # Resolve for all RIDs
+    all_resolved = {}  # (rid, wid) -> [pack]
+    for rid in SUPPORTED_RIDS:
+        for wid in workload_ids:
+            resolved = resolve_workload_packs(wid, workloads, packs, rid)
+            all_resolved[(rid, wid)] = resolved
+
+    # Collect all unique packs across all RIDs
+    unique_packs = {}
+    for pack_list in all_resolved.values():
+        for p in pack_list:
+            key = (p["nugetId"], p["version"])
+            if key not in unique_packs:
+                unique_packs[key] = p
+
+    # Fetch hashes
+    for key, p in sorted(unique_packs.items()):
+        try:
+            p["hash"] = fetch_nuget_hash(p["nugetId"], p["version"])
+        except (RuntimeError, urllib.error.URLError, TimeoutError) as error:
+            affected = [
+                f"{wid} ({rid})" for (rid, wid), pack_list in all_resolved.items()
+                if any((pack["nugetId"], pack["version"]) == key for pack in pack_list)
+            ]
+            raise RuntimeError(f"{error}; required by {', '.join(affected)}") from error
+
+    # Generate Nix
+    lines = []
+    lines.append("# Auto-generated workload pack data. Do not edit.")
+    lines.append(f"# Generated by generate-workload-data.py for SDK band {band}")
+    lines.append("{")
+    lines.append(f'  sdkBand = "{band}";')
+    lines.append("  featureBands = {")
+    for sdk_version, feature_band in sorted((feature_bands or {}).items()):
+        lines.append(f'    "{sdk_version}" = "{feature_band}";')
+    lines.append("  };")
+    lines.append("  manifestVersions = {")
+    for manifest_id, version in sorted((manifest_versions or {}).items()):
+        lines.append(f'    "{manifest_id}" = "{version}";')
+    lines.append("  };")
+    lines.append("")
+    lines.append("  # All pack hashes (keyed by lowercase pname/version)")
+    lines.append("  packHashes = {")
+    for key in sorted(unique_packs.keys()):
+        p = unique_packs[key]
+        nix_key = f"{p['nugetId']}.{p['version']}".lower()
+        lines.append(f'    "{nix_key}" = {{')
+        lines.append(f'      pname = "{p["nugetId"]}";')
+        lines.append(f'      version = "{p["version"]}";')
+        lines.append(f'      kind = "{p["kind"]}";')
+        lines.append(f'      hash = "{p["hash"]}";')
+        lines.append("    };")
+    lines.append("  };")
+    lines.append("")
+
+    # Per-RID workload -> pack mappings
+    lines.append("  workloadPackNames = {")
+    for rid in SUPPORTED_RIDS:
+        lines.append(f'    "{rid}" = {{')
+        for wid in sorted(workload_ids):
+            pack_list = all_resolved.get((rid, wid), [])
+            if pack_list:
+                pack_keys = [
+                    f'"{p["nugetId"]}.{p["version"]}"'.lower() for p in pack_list
+                ]
+                lines.append(f'      "{wid}" = [')
+                for pk in pack_keys:
+                    lines.append(f"        {pk}")
+                lines.append("      ];")
+        lines.append("    };")
+    lines.append("  };")
+    lines.append("}")
+
+    return "\n".join(lines)
+
+
+def discover_sdks(dotnet_version: str) -> list[dict]:
+    directory = Path(__file__).resolve().parent
+    result = subprocess.run(
+        [
+            "nix-instantiate", "--eval", "--strict", "--json", "--read-write-mode",
+            str(directory / "workload-manifest-resolver" / "sdks.nix"),
+            "--arg", "pkgs", f"import {directory.parents[3]} {{}}",
+            "--argstr", "channel", dotnet_version,
+        ],
+        check=True, stdout=subprocess.PIPE, text=True,
+    )
+    sdks = json.loads(result.stdout)
+    if not sdks:
+        raise RuntimeError(f"No SDKs found for .NET {dotnet_version}")
+    # Compare binary SDKs first; aliases of the same unwrapped SDK need no extra build.
+    sdks.sort(key=lambda sdk: (not sdk["name"].endswith("-bin"), sdk["name"]))
+    unique = {}
+    for sdk in sdks:
+        unique.setdefault(sdk["sdkDrv"], sdk)
+    return list(unique.values())
+
+
+def read_sdk_catalog(sdk: dict) -> tuple[dict, str]:
+    print(f"Resolving manifests for {sdk['name']} ({sdk['version']})", file=sys.stderr)
+    with tempfile.TemporaryDirectory(prefix="workload-resolver-") as temporary:
+        root = Path(temporary) / "resolver"
+        subprocess.run(
+            ["nix-store", "--realise", sdk["resolverDrv"], "--add-root", str(root), "--indirect"],
+            check=True, stdout=subprocess.DEVNULL,
+        )
+        result = subprocess.run(
+            [str(root / "bin" / "dotnet-workload-manifest-resolver"), sdk["sdkRoot"], sdk["version"]],
+            check=True, stdout=subprocess.PIPE, text=True,
+        )
+        selection = json.loads(result.stdout)
+        if selection["sdkVersion"] != sdk["version"]:
+            raise ValueError(f"Resolver returned the wrong SDK version for {sdk['name']}")
+        return load_selected_manifests(selection), selection["sdkFeatureBand"]
+
+
+def validate_workload_channel(directory: Path, version: str):
+    if not re.fullmatch(r"[0-9]+\.[0-9]+", version) or not (directory / f"{version}.nix").is_file():
+        raise ValueError(f"No workload data registered for .NET {version!r}")
+
+
+def generate_workload_data(dotnet_version: str) -> str:
+    validate_workload_channel(Path(__file__).resolve().parent / "workloads", dotnet_version)
+    sdks = discover_sdks(dotnet_version)
+    catalog, band = read_sdk_catalog(sdks[0])
+    feature_bands = {sdks[0]["version"]: band}
+    for sdk in sdks[1:]:
+        other, other_band = read_sdk_catalog(sdk)
+        check_catalog_compatibility(sdks[0]["name"], catalog, sdk["name"], other)
+        feature_bands[sdk["version"]] = other_band
+
+    workloads, packs, manifest_versions = {}, {}, {}
+    for manifest_id, manifest in catalog.items():
+        workloads.update(manifest["workloads"])
+        packs.update(manifest["packs"])
+        manifest_versions[manifest_id] = f"{manifest['featureBand']}/{manifest['version']}"
+
+    workload_ids = [
+        wid
+        for wid, wdef in workloads.items()
+        if not wdef.get("abstract") and not wdef.get("redirect-to")
+    ]
+
+    print(f"Resolving workloads: {workload_ids}", file=sys.stderr)
+
+    return generate_nix(workload_ids, workloads, packs, band, manifest_versions, feature_bands)
+
+
+def update_workload_data(directory: Path, versions: list[str]):
+    for version in versions:
+        validate_workload_channel(directory, version)
+    with tempfile.TemporaryDirectory(prefix=".workloads-", dir=directory) as temporary:
+        for version in versions:
+            print(f"=== Generating workload data for .NET {version} ===", file=sys.stderr)
+            staged = Path(temporary) / f"{version}.nix"
+            staged.write_text(generate_workload_data(version) + "\n")
+            subprocess.run(["nixfmt", str(staged)], check=True)
+            subprocess.run(
+                ["nix-instantiate", "--eval", "--strict", "--json", str(staged)],
+                check=True, stdout=subprocess.DEVNULL,
+            )
+        for version in versions:
+            os.replace(Path(temporary) / f"{version}.nix", directory / f"{version}.nix")
+
+
+def main():
+    directory = Path(__file__).resolve().parent / "workloads"
+    if sys.argv[1:2] == ["--write"]:
+        versions = sys.argv[2:] or sorted(path.stem for path in directory.glob("*.nix"))
+        update_workload_data(directory, list(dict.fromkeys(versions)))
+    elif len(sys.argv) == 2:
+        print(generate_workload_data(sys.argv[1]))
+    else:
+        raise ValueError("Usage: generate-workload-data.py [--write] <major.minor>")
+
+
+if __name__ == "__main__":
+    try:
+        main()
+    except (RuntimeError, ValueError, OSError, subprocess.CalledProcessError) as error:
+        print(f"Workload generation failed: {error}", file=sys.stderr)
+        sys.exit(1)
diff --git a/pkgs/development/compilers/dotnet/tests/test-resolver.py b/pkgs/development/compilers/dotnet/tests/test-resolver.py
new file mode 100644
index 000000000000..2174e00e243a
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/tests/test-resolver.py
@@ -0,0 +1,70 @@
+import json
+import os
+import subprocess
+import sys
+import tempfile
+import unittest
+from pathlib import Path
+
+
+resolver = sys.argv.pop(1)
+
+
+class ResolverTests(unittest.TestCase):
+    def setUp(self):
+        self.directory = tempfile.TemporaryDirectory()
+        self.addCleanup(self.directory.cleanup)
+        self.root = Path(self.directory.name)
+
+    def manifest(self, band, name, version):
+        path = self.root / "sdk-manifests" / band / name / version / "WorkloadManifest.json"
+        path.parent.mkdir(parents=True, exist_ok=True)
+        path.write_text(json.dumps({"version": version, "workloads": {}, "packs": {}}))
+        return path
+
+    def select(self, version, names, env=None):
+        directory = self.root / "sdk" / version
+        directory.mkdir(parents=True, exist_ok=True)
+        (directory / "KnownWorkloadManifests.txt").write_text("\n".join(names))
+        result = subprocess.run(
+            [resolver, str(self.root), version], env=env,
+            check=True, capture_output=True, text=True,
+        )
+        return json.loads(result.stdout)
+
+    def test_fallback_is_per_manifest(self):
+        aspire = self.manifest("8.0.100", "microsoft.net.sdk.aspire", "8.2.2")
+        android = self.manifest("9.0.100", "microsoft.net.sdk.android", "35.0.7")
+        result = self.select("9.0.115", ["microsoft.net.sdk.aspire", "microsoft.net.sdk.android"])
+        self.assertEqual({entry["path"] for entry in result["manifests"]}, {str(aspire), str(android)})
+        self.assertEqual(result["sdkFeatureBand"], "9.0.100")
+
+    def test_preview_uses_base_band_and_previous_preview(self):
+        mobile = self.manifest("11.0.100-preview.1", "microsoft.net.sdk.android", "36.1.0")
+        wasm = self.manifest("11.0.100", "microsoft.net.workload.mono.toolchain.current", "11.0.0")
+        result = self.select(
+            "11.0.100-preview.2.26159.112",
+            ["microsoft.net.sdk.android", "microsoft.net.workload.mono.toolchain.current"],
+        )
+        self.assertEqual({entry["path"] for entry in result["manifests"]}, {str(mobile), str(wasm)})
+
+    def test_latest_manifest_version_wins_without_using_future_band(self):
+        name = "microsoft.net.sdk.android"
+        self.manifest("10.0.100", name, "36.0.9")
+        newest = self.manifest("10.0.100", name, "36.0.10")
+        self.manifest("10.0.300", name, "37.0.0")
+        result = self.select("10.0.201", [name])
+        self.assertEqual([entry["path"] for entry in result["manifests"]], [str(newest)])
+
+    def test_unknown_older_manifest_and_ambient_roots_are_ignored(self):
+        self.manifest("8.0.100", "microsoft.net.sdk.aspire", "8.2.2")
+        android = self.manifest("10.0.100", "microsoft.net.sdk.android", "36.0.0")
+        environment = os.environ | {
+            "DOTNETSDK_WORKLOAD_MANIFEST_IGNORE_DEFAULT_ROOTS": "1",
+            "DOTNETSDK_WORKLOAD_MANIFEST_ROOTS": str(self.root / "nonexistent"),
+        }
+        result = self.select("10.0.105", ["microsoft.net.sdk.android"], environment)
+        self.assertEqual([entry["path"] for entry in result["manifests"]], [str(android)])
+
+
+unittest.main()
diff --git a/pkgs/development/compilers/dotnet/tests/test-workloads.py b/pkgs/development/compilers/dotnet/tests/test-workloads.py
new file mode 100644
index 000000000000..933039b17d3e
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/tests/test-workloads.py
@@ -0,0 +1,168 @@
+import importlib.util
+import base64
+import hashlib
+import io
+import json
+import subprocess
+import sys
+import tempfile
+import unittest
+import urllib.error
+from pathlib import Path
+from unittest.mock import MagicMock, patch
+
+
+sys.dont_write_bytecode = True
+spec = importlib.util.spec_from_file_location(
+    "workloads", Path(__file__).resolve().parents[1] / "generate-workload-data.py"
+)
+workloads = importlib.util.module_from_spec(spec)
+spec.loader.exec_module(workloads)
+
+
+class WorkloadTests(unittest.TestCase):
+    def setUp(self):
+        workloads.fetch_nuget_hash.cache_clear()
+        base_url = patch.object(workloads, "nuget_package_base_url",
+                                return_value="https://example.invalid/flat")
+        base_url.start()
+        self.addCleanup(base_url.stop)
+
+    def test_hash_metadata_avoids_downloading_content(self):
+        encoded = base64.b64encode(bytes(64)).decode()
+        response = MagicMock()
+        response.__enter__.return_value.headers = {"x-ms-meta-sha512": encoded}
+        with patch.object(workloads.urllib.request, "urlopen", return_value=response) as fetch:
+            self.assertEqual(workloads.fetch_nuget_hash("Demo.Pack", "1.0.0"), "sha512-" + encoded)
+        self.assertEqual(fetch.call_count, 1)
+        self.assertEqual(fetch.call_args.args[0].method, "HEAD")
+
+    def test_hash_falls_back_to_package_content(self):
+        response = MagicMock()
+        response.__enter__.return_value.headers = {}
+        content = b"package content"
+        with patch.object(workloads.urllib.request, "urlopen",
+                          side_effect=[response, io.BytesIO(content)]):
+            self.assertEqual(
+                workloads.fetch_nuget_hash("Demo.Pack", "1.0.0"),
+                "sha512-" + base64.b64encode(hashlib.sha512(content).digest()).decode(),
+            )
+
+    def test_missing_required_pack_fails(self):
+        with self.assertRaisesRegex(RuntimeError, "Missing"):
+            workloads.resolve_workload_packs(
+                "demo", {"demo": {"packs": ["Missing"]}}, {}, "linux-x64"
+            )
+
+    def test_missing_inherited_workload_fails(self):
+        with self.assertRaisesRegex(RuntimeError, "base"):
+            workloads.resolve_workload_packs(
+                "demo", {"demo": {"extends": ["base"]}}, {}, "linux-x64"
+            )
+
+    def test_unsupported_platform_is_not_a_missing_dependency(self):
+        self.assertEqual(
+            workloads.resolve_workload_packs(
+                "demo", {"demo": {"platforms": ["osx-arm64"], "packs": ["Missing"]}},
+                {}, "linux-x64"
+            ),
+            [],
+        )
+
+    def test_404_is_fatal_without_retrying(self):
+        error = urllib.error.HTTPError("https://example.invalid", 404, "Missing", {}, None)
+        with patch.object(workloads.urllib.request, "urlopen", side_effect=error) as fetch:
+            with self.assertRaisesRegex(RuntimeError, "Demo.Pack.*1.0.0.*404"):
+                workloads.fetch_nuget_hash("Demo.Pack", "1.0.0")
+        self.assertEqual(fetch.call_count, 1)
+
+    def test_fetch_failure_identifies_affected_workload_and_rid(self):
+        with patch.object(workloads, "fetch_nuget_hash", side_effect=RuntimeError("404")):
+            with self.assertRaisesRegex(RuntimeError, "demo.*linux-x64"):
+                workloads.generate_nix(
+                    ["demo"], {"demo": {"packs": ["Demo.Pack"]}},
+                    {"Demo.Pack": {"version": "1.0.0"}}, "9.0.100"
+                )
+
+    def test_library_pack_role_and_preview_metadata_survive_generation(self):
+        with patch.object(workloads, "fetch_nuget_hash", return_value="sha512-test"):
+            result = workloads.generate_nix(
+                ["demo"], {"demo": {"packs": ["Library"]}},
+                {"Library": {"version": "1.0.0", "kind": "library"}},
+                "11.0.100-preview.2",
+                feature_bands={"11.0.100-preview.2.123": "11.0.100-preview.2"},
+            )
+        self.assertIn('kind = "library";', result)
+        self.assertIn('"11.0.100-preview.2.123" = "11.0.100-preview.2";', result)
+
+    def test_catalog_comparison_ignores_store_paths_but_not_definitions(self):
+        with tempfile.TemporaryDirectory() as tmp:
+            manifests = []
+            for name in ("one", "two"):
+                path = Path(tmp) / name
+                path.write_text(json.dumps({"workloads": {"demo": {}}, "packs": {}}))
+                manifests.append({
+                    "manifests": [{"id": "demo", "path": str(path),
+                                   "featureBand": "8.0.100", "version": "1.0.0"}]
+                })
+            first = workloads.load_selected_manifests(manifests[0])
+            second = workloads.load_selected_manifests(manifests[1])
+            self.assertEqual(first, second)
+            Path(tmp, "two").write_text('{"workloads": {"different": {}}, "packs": {}}')
+            changed = workloads.load_selected_manifests(manifests[1])
+            with self.assertRaisesRegex(RuntimeError, "sdk-two.*demo"):
+                workloads.check_catalog_compatibility("sdk-one", first, "sdk-two", changed)
+
+    def test_omitted_sdk_channels_fail_before_sdk_discovery(self):
+        with patch.object(workloads, "discover_sdks",
+                          side_effect=AssertionError("An omitted SDK must not be evaluated")):
+            for version in ("8.0", "9.0"):
+                with self.subTest(version=version):
+                    with self.assertRaisesRegex(ValueError, "No workload data registered"):
+                        workloads.generate_workload_data(version)
+
+    def test_later_channel_failure_preserves_all_files(self):
+        with tempfile.TemporaryDirectory() as tmp:
+            directory = Path(tmp)
+            for version in ("8.0", "9.0"):
+                (directory / f"{version}.nix").write_text(f"old {version}")
+            with (
+                patch.object(workloads, "generate_workload_data",
+                             side_effect=["{}", RuntimeError("required pack missing")]),
+                patch.object(workloads.subprocess, "run"),
+            ):
+                with self.assertRaisesRegex(RuntimeError, "required pack missing"):
+                    workloads.update_workload_data(directory, ["8.0", "9.0"])
+            for version in ("8.0", "9.0"):
+                self.assertEqual((directory / f"{version}.nix").read_text(), f"old {version}")
+            self.assertEqual(len(list(directory.iterdir())), 2)
+
+    def test_validation_failure_preserves_file(self):
+        with tempfile.TemporaryDirectory() as tmp:
+            directory = Path(tmp)
+            (directory / "9.0.nix").write_text("old")
+            with (
+                patch.object(workloads, "generate_workload_data", return_value="{}"),
+                patch.object(workloads.subprocess, "run",
+                             side_effect=subprocess.CalledProcessError(1, "nixfmt")),
+            ):
+                with self.assertRaises(subprocess.CalledProcessError):
+                    workloads.update_workload_data(directory, ["9.0"])
+            self.assertEqual((directory / "9.0.nix").read_text(), "old")
+
+    def test_success_publishes_only_requested_channels(self):
+        with tempfile.TemporaryDirectory() as tmp:
+            directory = Path(tmp)
+            for version in ("8.0", "9.0"):
+                (directory / f"{version}.nix").write_text("old")
+            with (
+                patch.object(workloads, "generate_workload_data", return_value="{}"),
+                patch.object(workloads.subprocess, "run"),
+            ):
+                workloads.update_workload_data(directory, ["9.0"])
+            self.assertEqual((directory / "9.0.nix").read_text(), "{}\n")
+            self.assertEqual((directory / "8.0.nix").read_text(), "old")
+
+
+if __name__ == "__main__":
+    unittest.main()
diff --git a/pkgs/development/compilers/dotnet/update-workloads.sh b/pkgs/development/compilers/dotnet/update-workloads.sh
new file mode 100755
index 000000000000..7658a3da289f
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/update-workloads.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p python3 nix nixfmt
+# shellcheck shell=bash
+
+# Regenerate workload pack data for all supported .NET versions.
+# Run from the nixpkgs root:
+#   ./pkgs/development/compilers/dotnet/update-workloads.sh [version...]
+#
+# Examples:
+#   ./pkgs/development/compilers/dotnet/update-workloads.sh        # all versions
+#   ./pkgs/development/compilers/dotnet/update-workloads.sh 10.0   # just 10.0
+
+set -Eeuo pipefail
+
+script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+exec python3 "$script_dir/generate-workload-data.py" --write "$@"
diff --git a/pkgs/development/compilers/dotnet/workload-manifest-resolver/Program.cs b/pkgs/development/compilers/dotnet/workload-manifest-resolver/Program.cs
new file mode 100644
index 000000000000..e2b2411423c8
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/workload-manifest-resolver/Program.cs
@@ -0,0 +1,35 @@
+using System;
+using System.Collections;
+using System.Linq;
+using System.Text.Json;
+using Microsoft.NET.Sdk.WorkloadManifestReader;
+
+if (args.Length != 2)
+{
+    Console.Error.WriteLine("Usage: dotnet-workload-manifest-resolver SDK_ROOT SDK_VERSION");
+    return 1;
+}
+
+foreach (DictionaryEntry variable in Environment.GetEnvironmentVariables())
+{
+    if (((string)variable.Key).StartsWith("DOTNETSDK_WORKLOAD_", StringComparison.Ordinal))
+    {
+        Environment.SetEnvironmentVariable((string)variable.Key, null);
+    }
+}
+
+var provider = new SdkDirectoryWorkloadManifestProvider(
+    args[0], args[1], userProfileDir: null, globalJsonPath: null);
+Console.WriteLine(JsonSerializer.Serialize(new
+{
+    sdkVersion = args[1],
+    sdkFeatureBand = provider.GetSdkFeatureBand(),
+    manifests = provider.GetManifests().Select(manifest => new
+    {
+        id = manifest.ManifestId,
+        path = manifest.ManifestPath,
+        featureBand = manifest.ManifestFeatureBand,
+        version = manifest.ManifestVersion,
+    }),
+}));
+return 0;
diff --git a/pkgs/development/compilers/dotnet/workload-manifest-resolver/WorkloadManifestResolver.csproj b/pkgs/development/compilers/dotnet/workload-manifest-resolver/WorkloadManifestResolver.csproj
new file mode 100644
index 000000000000..f67692454a34
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/workload-manifest-resolver/WorkloadManifestResolver.csproj
@@ -0,0 +1,16 @@
+<Project Sdk="Microsoft.NET.Sdk">
+  <PropertyGroup>
+    <OutputType>Exe</OutputType>
+    <TargetFramework>$(ResolverTargetFramework)</TargetFramework>
+    <Nullable>enable</Nullable>
+    <RestoreSources>$(MSBuildThisFileDirectory)empty-feed</RestoreSources>
+  </PropertyGroup>
+  <ItemGroup>
+    <Reference Include="Microsoft.NET.Sdk.WorkloadManifestReader">
+      <HintPath>$(SDKDirectory)/Microsoft.NET.Sdk.WorkloadManifestReader.dll</HintPath>
+    </Reference>
+    <Reference Include="Microsoft.Deployment.DotNet.Releases">
+      <HintPath>$(SDKDirectory)/Microsoft.Deployment.DotNet.Releases.dll</HintPath>
+    </Reference>
+  </ItemGroup>
+</Project>
diff --git a/pkgs/development/compilers/dotnet/workload-manifest-resolver/default.nix b/pkgs/development/compilers/dotnet/workload-manifest-resolver/default.nix
new file mode 100644
index 000000000000..9296729e8e4b
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/workload-manifest-resolver/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  runCommand,
+  makeWrapper,
+  sdk,
+}:
+
+runCommand "dotnet-workload-manifest-resolver-${sdk.version}"
+  {
+    nativeBuildInputs = [
+      sdk
+      makeWrapper
+    ];
+    propagatedSandboxProfile = toString sdk.__propagatedSandboxProfile;
+  }
+  ''
+    cp ${./Program.cs} Program.cs
+    cp ${./WorkloadManifestResolver.csproj} WorkloadManifestResolver.csproj
+    mkdir empty-feed
+    export HOME="$TMPDIR/home"
+    mkdir -p "$HOME"
+    dotnet build --nologo \
+      -p:ResolverTargetFramework=net${lib.versions.majorMinor sdk.version} \
+      -p:SDKDirectory=${sdk}/share/dotnet/sdk/${sdk.version} \
+      --output "$out/lib"
+    makeWrapper ${sdk}/bin/dotnet "$out/bin/dotnet-workload-manifest-resolver" \
+      --add-flags "$out/lib/WorkloadManifestResolver.dll"
+  ''
diff --git a/pkgs/development/compilers/dotnet/workload-manifest-resolver/sdks.nix b/pkgs/development/compilers/dotnet/workload-manifest-resolver/sdks.nix
new file mode 100644
index 000000000000..eae90a995701
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/workload-manifest-resolver/sdks.nix
@@ -0,0 +1,22 @@
+{ pkgs, channel }:
+
+let
+  prefix = "sdk_" + builtins.replaceStrings [ "." ] [ "_" ] channel;
+  names = builtins.filter (name: builtins.match "${prefix}(_[0-9]+xx)?(-bin|-source)?" name != null) (
+    builtins.attrNames pkgs.dotnetCorePackages
+  );
+in
+map (
+  name:
+  let
+    sdk = pkgs.dotnetCorePackages.${name};
+    resolver = pkgs.callPackage ./. { inherit sdk; };
+  in
+  {
+    inherit name;
+    inherit (sdk) version;
+    sdkDrv = sdk.unwrapped.drvPath;
+    sdkRoot = "${sdk.unwrapped}/share/dotnet";
+    resolverDrv = resolver.drvPath;
+  }
+) names
