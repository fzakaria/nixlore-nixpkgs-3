From: "Samuel Lair" <lair001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] theme-forge-stellar-loom: init at 0.6.0
Date: Sat, 19 Sep 2026 16:20:42 +0000
Message-ID: <564975.patch.d0b40ec8e300@nixpkgs.nixlore.dev>
In-Reply-To: <564975@nixpkgs.nixlore.dev>
References: <564975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564975/commits/d0b40ec8e300b047c5d41cefc0e487bcf3583e48
X-GitHub-Login: lair001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../th/theme-forge-stellar-loom/package.nix   | 69 +++++++++++++
 .../th/theme-forge-stellar-loom/smoke-test.py | 98 +++++++++++++++++++
 2 files changed, 167 insertions(+)
 create mode 100644 pkgs/by-name/th/theme-forge-stellar-loom/package.nix
 create mode 100644 pkgs/by-name/th/theme-forge-stellar-loom/smoke-test.py

diff --git a/pkgs/by-name/th/theme-forge-stellar-loom/package.nix b/pkgs/by-name/th/theme-forge-stellar-loom/package.nix
new file mode 100644
index 000000000000..d5b8465f41d6
--- /dev/null
+++ b/pkgs/by-name/th/theme-forge-stellar-loom/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs_22,
+  python3,
+  runCommand,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "theme-forge-stellar-loom";
+  version = "0.6.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Knowledge-Forge-AI";
+    repo = "theme-forge-stellar-loom";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/ti9qTE4ElQPrk8iNHiZh8AIDssRR5XZDDQhwxrXvyI=";
+  };
+
+  npmDepsHash = "sha256-oNoO696T7VnSejZ/BWPom0ZaQ7SNzZ3EbNt9iiEFseQ=";
+
+  nodejs = nodejs_22;
+
+  npmFlags = [ "--ignore-scripts" ];
+
+  # The catalog compiler verifies the SHA-256 of every installed dist/*.js and
+  # bin/*.js file against dist/catalog-build-evidence.json at runtime.
+  postBuild = ''
+    node tools/build-catalog-evidence.mjs
+  '';
+
+  # Rewriting the bin/*.js shebangs would invalidate that evidence; the
+  # wrappers invoke Node directly, so the shebangs are not used.
+  dontPatchShebangs = true;
+
+  makeWrapperArgs = [
+    "--unset"
+    "NODE_PATH"
+    "--unset"
+    "NODE_OPTIONS"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.smoke = runCommand "${finalAttrs.pname}-smoke-test" { } ''
+      export HOME="$TMPDIR"
+      ${lib.getExe python3} ${./smoke-test.py} ${finalAttrs.finalPackage} ${finalAttrs.version}
+      touch "$out"
+    '';
+  };
+
+  meta = {
+    description = "Starlight theme-builder backend, library, and CLI";
+    homepage = "https://github.com/Knowledge-Forge-AI/theme-forge-stellar-loom";
+    changelog = "https://github.com/Knowledge-Forge-AI/theme-forge-stellar-loom/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ lair001 ];
+    mainProgram = "tfsl";
+    platforms = nodejs_22.meta.platforms;
+  };
+})
diff --git a/pkgs/by-name/th/theme-forge-stellar-loom/smoke-test.py b/pkgs/by-name/th/theme-forge-stellar-loom/smoke-test.py
new file mode 100644
index 000000000000..284c6c478fae
--- /dev/null
+++ b/pkgs/by-name/th/theme-forge-stellar-loom/smoke-test.py
@@ -0,0 +1,98 @@
+"""Exercise the installed Loom CLI and batch interface offline."""
+
+import hashlib
+import json
+from pathlib import Path
+import subprocess
+import sys
+import tempfile
+
+prefix = Path(sys.argv[1])
+version = sys.argv[2]
+cli = prefix / "bin/tfsl"
+batch = prefix / "bin/tfsl-batch"
+package = prefix / "lib/node_modules/@knowledge-forge-ai/theme-forge-stellar-loom"
+fixture = package / "examples/amber-forge.theme.json"
+catalog = package / "examples/loom-black-catalog.json"
+
+
+def run(executable, *args, data=None, expected=0):
+    p = subprocess.run(
+        [str(executable), *map(str, args)],
+        input=data or "",
+        text=True,
+        capture_output=True,
+        timeout=60,
+    )
+    assert p.returncode == expected, (p.returncode, p.stdout, p.stderr)
+    return p.stdout
+
+
+assert version in run(cli, "--version")
+assert "compile" in run(cli, "--help")
+with tempfile.TemporaryDirectory() as td:
+    work = Path(td)
+    assert json.loads(run(cli, "validate", fixture, "--json"))["status"] == "success"
+    outputs = []
+    for name in ("first", "second"):
+        dest = work / name
+        status = json.loads(run(cli, "compile", fixture, "--out", dest, "--json"))
+        css = (dest / "theme.css").read_bytes()
+        assert b"--sl-color-accent:" in css
+        assert hashlib.sha256(css).hexdigest() == status["outputDigest"]
+        assert isinstance(json.loads((dest / "theme.descriptor.json").read_text()), dict)
+        outputs.append(css)
+    assert outputs[0] == outputs[1], "compilation was not deterministic"
+
+    request = {
+        "action": "compile",
+        "uiRevision": 7,
+        "specification": json.loads(fixture.read_text()),
+    }
+    result = json.loads(run(batch, data=json.dumps(request)))
+    assert result["status"] == "success" and result["valid"] is True
+    assert result["uiRevision"] == 7
+    assert result["compiledCss"].encode() == outputs[0]
+
+    # The catalog exchange verifies the installed executable files against
+    # dist/catalog-build-evidence.json, so this also catches fixup changes.
+    metadata = work / "package-metadata.json"
+    metadata.write_text(
+        json.dumps(
+            {
+                "name": "@fixture/nixpkgs-smoke",
+                "version": "1.0.0",
+                "description": "nixpkgs smoke test",
+                "author": "nixpkgs",
+            }
+        )
+    )
+    packet_path = work / "candidate.packet.json"
+    created = json.loads(
+        run(
+            cli,
+            "exchange",
+            "catalog-create",
+            catalog,
+            "--package",
+            metadata,
+            "--out",
+            packet_path,
+        )
+    )
+    assert created["status"] == "success" and created["candidateDigest"]
+    packet = json.loads(packet_path.read_text())
+    assert packet["producer"]["executableDigest"]
+    verified = json.loads(run(cli, "exchange", "catalog-verify", packet_path))
+    assert verified["valid"] and not verified["errors"]
+    assert verified["candidateDigest"] == packet["candidateDigest"]
+    packet["selectedAccent"] = "invalid-accent-override"
+    tampered = work / "tampered.packet.json"
+    tampered.write_text(json.dumps(packet))
+    rejected = json.loads(run(cli, "exchange", "catalog-verify", tampered, expected=1))
+    assert rejected.get("valid") is not True and rejected.get("status") != "success"
+
+    bad = work / "invalid.json"
+    bad.write_text("{}\n")
+    assert json.loads(run(cli, "validate", bad, "--json", expected=1))["status"] == "error"
+print("Loom: version, help, deterministic CSS, batch, catalog exchange and invalid input passed")
