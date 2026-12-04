From: "frahz" <me@frahz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] single-file-cli: 1.1.49 -> 2.39.0
Date: Fri, 04 Dec 2026 20:30:42 +0000
Message-ID: <597638.patch.4726c33cae97@nixpkgs.nixlore.dev>
In-Reply-To: <597638@nixpkgs.nixlore.dev>
References: <597638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597638/commits/4726c33cae97246d8506f183f98024066b14e9cb
X-GitHub-Login: frahz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gildas-lormeau/single-file-cli/releases/tag/v2.39.0
Assisted-by: Codex (GPT-6)
---
 doc/release-notes/rl-2705.section.md        |  2 +
 pkgs/by-name/si/single-file-cli/package.nix | 47 ++++++++++++---------
 2 files changed, 30 insertions(+), 19 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index f0b1dbf3b9fa..f9bbffeed7b6 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -50,6 +50,8 @@
 
 - `renovate` has been updated to major version 45, which contains breaking changes. See the [upstream release notes](https://github.com/renovatebot/renovate/releases/tag/45.0.0).
 
+- `single-file-cli` has been updated from 1.1.49 to 2.39.0. See the [upstream releases](https://github.com/gildas-lormeau/single-file-cli/releases) for changes to command-line options and browser support.
+
 - `nitrotpm-tools` has been updated from 1.1.2 to 2.0.0, which contains several breaking changes:
   - `nitro-tpm-attest` now needs the kernel resource manager `/dev/tpmrm0`, and `TPM_RESOURCE_MANAGER_DEVICE` sets its path.
   - On kernels before 6.3, `nitro-tpm-attest` also needs `/dev/tpm0`, and `TPM_DEVICE` now only sets the path of this device.
diff --git a/pkgs/by-name/si/single-file-cli/package.nix b/pkgs/by-name/si/single-file-cli/package.nix
index 541fd9bdd95c..5cfb14431173 100644
--- a/pkgs/by-name/si/single-file-cli/package.nix
+++ b/pkgs/by-name/si/single-file-cli/package.nix
@@ -5,50 +5,59 @@
   fetchFromGitHub,
   chromium,
   python3,
+  nix-update-script,
 }:
-buildNpmPackage {
+
+buildNpmPackage (finalAttrs: {
   pname = "single-file-cli";
-  version = "1.1.49";
+  version = "2.39.0";
 
   src = fetchFromGitHub {
     owner = "gildas-lormeau";
     repo = "single-file-cli";
-    rev = "af0f6f119edd8bf82bce3860fa55cfad869ac874";
-    hash = "sha256-5pozqrIIanoLF4eugLxPRsUaoUYJurliovFFBYO/mC4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3m43WVdfciWS5/XFx48P0WqjLKHqz0Z/djs0W87xr6g=";
   };
-  npmDepsHash = "sha256-wiBpWw9nb/pWVGIc4Vl/IxxR5ic0LzLMMr3WxRNvYdM=";
+  npmDepsHash = "sha256-FMTAJq1ht/J2OfKQxjN4J/7GVRJr2jEeSIG8uYG0ebY=";
 
-  nativeCheckInputs = [ chromium ];
-  doCheck = stdenv.hostPlatform.isLinux;
+  dontNpmBuild = true;
 
-  postBuild = ''
-    patchShebangs ./single-file
-  '';
+  nativeCheckInputs = [
+    chromium
+    python3
+  ];
+  doCheck = stdenv.hostPlatform.isLinux;
 
   checkPhase = ''
     runHook preCheck
 
-    ${python3}/bin/python -m http.server --bind 127.0.0.1 &
+    python -m http.server --bind 127.0.0.1 &
     pid=$!
+    trap 'kill "$pid"; wait "$pid" || true' EXIT
 
-    ./single-file \
+    node single-file-node.js \
       --browser-headless \
-      --browser-executable-path chromium-browser\
-      http://127.0.0.1:8000
+      --browser-executable-path "$(command -v chromium-browser)" \
+      http://127.0.0.1:8000 output.html
 
-    grep -F 'Page saved with SingleFile' 'Directory listing for'*.html
+    grep -F 'Page saved with SingleFile' output.html
+    grep -F 'Directory listing for' output.html
 
-    kill $pid
-    wait
+    kill "$pid"
+    wait "$pid" || true
+    trap - EXIT
 
     runHook postCheck
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "CLI tool for saving a faithful copy of a complete web page in a single HTML file";
     homepage = "https://github.com/gildas-lormeau/single-file-cli";
-    license = lib.licenses.agpl3Only;
+    changelog = "https://github.com/gildas-lormeau/single-file-cli/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ n8henrie ];
     mainProgram = "single-file";
   };
-}
+})
