From: "Casey Link" <14830+Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocis_5-bin: remove
Date: Thu, 24 Sep 2026 11:01:24 +0000
Message-ID: <566479.patch.50aa042a9fa0@nixpkgs.nixlore.dev>
In-Reply-To: <566479@nixpkgs.nixlore.dev>
References: <566479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566479/commits/50aa042a9fa097f29ba4c904ceb753ba7c77312b
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260924110124.CPjwJL_4Y_YfJTGK8Uw9jxBydbTsFnBae-IKQ0IcYRc@z>

Our version is from November 2024 and #384343 has not made progress in over a year.

Assisted-by: Pi (OpenAI gpt-6-astra)
---
 pkgs/by-name/oc/ocis_5-bin/package.nix |  78 -------
 pkgs/by-name/oc/ocis_5-bin/update.py   | 270 -------------------------
 pkgs/top-level/aliases.nix             |   1 +
 3 files changed, 1 insertion(+), 348 deletions(-)
 delete mode 100644 pkgs/by-name/oc/ocis_5-bin/package.nix
 delete mode 100755 pkgs/by-name/oc/ocis_5-bin/update.py

diff --git a/pkgs/by-name/oc/ocis_5-bin/package.nix b/pkgs/by-name/oc/ocis_5-bin/package.nix
deleted file mode 100644
index 623b3633f4b1..000000000000
--- a/pkgs/by-name/oc/ocis_5-bin/package.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-  autoPatchelfHook,
-}:
-
-let
-  arch =
-    {
-      i686-linux = "386";
-      x86_64-linux = "amd64";
-      aarch64-linux = "arm64";
-      armv7l-linux = "arm";
-      aarch64-darwin = "arm64";
-    }
-    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  os =
-    if stdenv.hostPlatform.isLinux then
-      "linux"
-    else if stdenv.hostPlatform.isDarwin then
-      "darwin"
-    else
-      throw "Unsupported OS";
-
-  hash =
-    {
-      hash_386-linux = "sha256-2RtkxtVk7YN7CfsIBpMP85g84MNTzrnEgk10eFdfyyw=";
-      hash_amd64-linux = "sha256-tmUfDKLO35qCs1hauJQKhJhcnMhqOpcqDFtAggMFhLE=";
-      hash_arm64-linux = "sha256-ggRDW1cnTHMQKvOvCDH3eptH3O3PgYaondlzOGHTjio=";
-      hash_arm-linux = "sha256-uMLRow1NeHufSI5B4k5qSIfH3lTxg+WxzLxgdedAz40=";
-      hash_arm64-darwin = "sha256-k5X2ZInFS/HlToOZPX23TRJqlx/XM1ZG++Xr4BHn8SY=";
-    }
-    ."hash_${arch}-${os}";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ocis_5-bin";
-  version = "5.0.9";
-
-  src = fetchurl {
-    url = "https://github.com/owncloud/ocis/releases/download/v${finalAttrs.version}/ocis-${finalAttrs.version}-${os}-${arch}";
-    inherit hash;
-  };
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [ autoPatchelfHook ];
-
-  installPhase = ''
-    runHook preInstall
-    install -D $src $out/bin/ocis
-    runHook postInstall
-  '';
-
-  passthru.updateScript = ./update.py;
-
-  meta = {
-    description = "ownCloud Infinite Scale Stack";
-    homepage = "https://owncloud.dev/ocis/";
-    changelog = "https://github.com/owncloud/ocis/releases/tag/v${finalAttrs.version}";
-    # oCIS is licensed under non-free EULA which can be found here :
-    # https://github.com/owncloud/ocis/releases/download/v5.0.1/End-User-License-Agreement-for-ownCloud-Infinite-Scale.pdf
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      ramblurr
-    ];
-
-    platforms =
-      (lib.intersectLists lib.platforms.linux (
-        lib.platforms.arm ++ lib.platforms.aarch64 ++ lib.platforms.x86
-      ))
-      ++ lib.platforms.darwin;
-
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    mainProgram = "ocis";
-  };
-})
diff --git a/pkgs/by-name/oc/ocis_5-bin/update.py b/pkgs/by-name/oc/ocis_5-bin/update.py
deleted file mode 100755
index 8436e735b6cb..000000000000
--- a/pkgs/by-name/oc/ocis_5-bin/update.py
+++ /dev/null
@@ -1,270 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i python3 -p common-updater-scripts gnused nix coreutils python312
-"""
-Updater script for the ocis_5-bin package.
-
-This script fetches an HTML table from a specified URL and parses it to determine the release type
-(either "Rolling" or "Production") of a given software version. It uses the built-in urllib.request
-for fetching the HTML content and the built-in html.parser for parsing the HTML. By relying only on
-standard library modules, we avoid dependencies on third-party libraries, which simplifies deployment
-and improves portability.
-"""
-import urllib.request
-import os
-import subprocess
-import json
-import sys
-from datetime import datetime
-from html.parser import HTMLParser
-
-TRACKING_CHANNEL = "Production"  # Either Rolling or Production
-
-GITHUB_TOKEN = os.getenv("GITHUB_TOKEN", None)
-
-MAJOR_VERSION = 5
-PKG_NAME = f"ocis_{MAJOR_VERSION}-5"
-
-class TableParser(HTMLParser):
-    def __init__(self, version):
-        super().__init__()
-        self.version = version
-        self.in_td = False
-        self.current_row = []
-        self.release_type = None
-        self.in_target_row = False
-
-    def handle_starttag(self, tag, attrs):
-        if tag == "td":
-            self.in_td = True
-
-        if tag == "a":
-            href = dict(attrs).get("href", "")
-            if self.version in href:
-                self.in_target_row = True
-
-    def handle_endtag(self, tag):
-        if tag == "td":
-            self.in_td = False
-
-        if tag == "tr" and self.in_target_row:
-            self.release_type = self.current_row[1]
-            self.in_target_row = False
-
-        if tag == "tr":
-            self.current_row = []
-
-    def handle_data(self, data):
-        if self.in_td:
-            self.current_row.append(data.strip())
-
-
-def get_release_type(content, version):
-    parser = TableParser(version)
-    parser.feed(content)
-    return parser.release_type
-
-
-def get_all_versions():
-    """Get versions from GitHub releases with pagination (up to 10 pages)."""
-    versions = []
-    page = 1
-    max_pages = 10
-    per_page = 30
-
-    while page <= max_pages:
-        url = f"https://api.github.com/repos/owncloud/ocis/releases?page={page}&per_page={per_page}"
-        req = urllib.request.Request(url)
-
-        if GITHUB_TOKEN:
-            req.add_header("Authorization", f"Bearer {GITHUB_TOKEN}")
-
-        req.add_header("Accept", "application/vnd.github.v3+json")
-        req.add_header("User-Agent", "ocis-bin-updater-script")
-
-        with urllib.request.urlopen(req) as response:
-            if response.status != 200:
-                raise Exception(f"HTTP request failed with status {response.status}")
-
-            data = response.read()
-            releases = json.loads(data)
-
-            if not releases:
-                break
-
-            for release in releases:
-                version = release["tag_name"].lstrip("v")
-                published_date = datetime.strptime(
-                    release["published_at"], "%Y-%m-%dT%H:%M:%SZ"
-                )
-                versions.append({"version": version, "published_date": published_date})
-
-            page += 1
-
-            if len(releases) < per_page:
-                break
-
-    if not versions:
-        raise Exception("No releases found in GitHub API response")
-
-    return versions
-
-
-def get_current_version():
-    result = subprocess.run(
-        [
-            "nix-instantiate",
-            "--eval",
-            "-E",
-            f"with import ./. {{}}; {PKG_NAME}.version or (lib.getVersion {PKG_NAME})",
-        ],
-        capture_output=True,
-        text=True,
-    )
-    result.check_returncode()
-    return result.stdout.strip().strip('"')
-
-
-def get_hash(os_name, arch, version):
-    url = f"https://github.com/owncloud/ocis/releases/download/v{version}/ocis-{version}-{os_name}-{arch}"
-    result = subprocess.run(
-        ["nix-prefetch-url", "--type", "sha256", url], capture_output=True, text=True
-    )
-    result.check_returncode()
-    pkg_hash = result.stdout.strip()
-    result = subprocess.run(
-        ["nix", "hash", "to-sri", f"sha256:{pkg_hash}"], capture_output=True, text=True
-    )
-    result.check_returncode()
-    return result.stdout.strip()
-
-
-def update_source_version(pkg_name, version, hash_value, system):
-    subprocess.run(
-        [
-            "update-source-version",
-            pkg_name,
-            version,
-            hash_value,
-            f"--system={system}",
-            "--ignore-same-version",
-        ],
-        check=True,
-    )
-
-
-def main():
-    print("Fetching all versions from GitHub API (with pagination)...")
-    all_versions = get_all_versions()
-    print(f"Found {len(all_versions)} versions across multiple pages")
-
-    if not all_versions:
-        print("Error: No versions fetched from GitHub API")
-        sys.exit(1)
-
-    # We depend on the fact that versions are sorted reverse chronologically
-    for version in all_versions:
-        if version["version"].startswith(str(MAJOR_VERSION)):
-            latest_version = version
-            break
-    print(f"Latest version from GitHub: {latest_version['version']}")
-
-    nix_current_version = get_current_version()
-    print(f"Current nix version: {nix_current_version}")
-
-    current_version = None
-    for version in all_versions:
-        if nix_current_version == version["version"]:
-            current_version = version
-            break
-
-    if not current_version:
-        available_versions = [v["version"] for v in all_versions]
-        print(
-            f"Error: Cannot find GitHub release for current nix version {nix_current_version}"
-        )
-        print(
-            f"Available versions (searched {len(available_versions)} across multiple pages): {', '.join(available_versions[:10])}..."
-        )
-        sys.exit(1)
-
-    print(f"Found current version {current_version['version']} in GitHub releases")
-
-    if current_version == latest_version:
-        print(f"{PKG_NAME} is already up-to-date: {current_version['version']}")
-        return
-
-    print("Fetching release roadmap information...")
-    roadmap_url = "https://owncloud.dev/ocis/release_roadmap/"
-    try:
-        response = urllib.request.urlopen(roadmap_url)
-        content = response.read().decode("utf-8")
-
-        latest_version_channel = get_release_type(content, latest_version["version"])
-        current_version_channel = get_release_type(content, current_version["version"])
-
-        print(
-            f"Latest version {latest_version['version']} is in channel: {latest_version_channel}"
-        )
-        print(
-            f"Current version {current_version['version']} is in channel: {current_version_channel}"
-        )
-    except Exception as e:
-        print(f"Warning: Failed to fetch release roadmap information: {e}")
-        print("Proceeding with update using latest version")
-        latest_version_channel = TRACKING_CHANNEL
-        current_version_channel = TRACKING_CHANNEL
-
-    target_version = None
-    if latest_version_channel == TRACKING_CHANNEL:
-        target_version = latest_version
-        print(
-            f"Using latest version {latest_version['version']} as it is in the {TRACKING_CHANNEL} channel"
-        )
-    elif latest_version_channel != TRACKING_CHANNEL:
-        print(f"Looking for a newer version in the {TRACKING_CHANNEL} channel...")
-        for version in all_versions:
-            try:
-                channel = get_release_type(content, version["version"])
-                if (
-                    channel == TRACKING_CHANNEL
-                    and version["published_date"] > current_version["published_date"]
-                ):
-                    target_version = version
-                    print(
-                        f"{PKG_NAME} found newer version {version['version']} in channel {TRACKING_CHANNEL}"
-                    )
-                    break
-            except Exception as e:
-                print(
-                    f"Warning: Failed to determine channel for version {version['version']}: {e}"
-                )
-
-    if not target_version:
-        print(
-            f"{PKG_NAME} could not find newer version in {TRACKING_CHANNEL} than the current {current_version['version']}"
-        )
-        return
-
-    print(
-        f"Updating {PKG_NAME} from {current_version['version']} to {target_version['version']}"
-    )
-
-    systems = [
-        ("darwin", "arm64", "aarch64-darwin"),
-        ("linux", "arm64", "aarch64-linux"),
-        ("linux", "arm", "armv7l-linux"),
-        ("linux", "amd64", "x86_64-linux"),
-        ("linux", "386", "i686-linux"),
-    ]
-
-    for os_name, arch, system in systems:
-        print(f"Calculating hash for {os_name}-{arch}...")
-        hash_value = get_hash(os_name, arch, target_version["version"])
-        print(f"Updating package for {system}...")
-        update_source_version(PKG_NAME, target_version["version"], hash_value, system)
-
-    print(f"Successfully updated {PKG_NAME} to version {target_version['version']}")
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bfc616f2fd8f..bfa74f9f1c17 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2124,6 +2124,7 @@ mapAliases {
   obexfs = throw "'obexfs'  has been removed as it was unmaintained upstream"; # Added 2026-05-31
   obliv-c = throw "obliv-c has been removed from Nixpkgs, as it has been unmaintained upstream for 4 years and does not build with supported GCC versions"; # Added 2025-08-18
   ocis = throw "'ocis' has been removed because the package was lagging three major versions behind upstream"; # added 2026-08-02
+  ocis_5-bin = throw "ocis_5-bin has been removed because it is outdated and no longer maintained in Nixpkgs"; # Added 2026-09-24
   oguri = throw "'oguri' has been removed from nixpkgs because the upstream repository was archived. Please see https://github.com/vilhalmer/oguri#notice-unmaintained for upstream's suggested replacements."; # Added 2026-05-04
   oil = throw "'oil' has been renamed to/replaced by 'oils-for-unix'"; # Converted to throw 2025-10-27
   olaris-server = throw "'olaris-server' has been removed as it failed to build since 2024"; # Added 2026-01-15
