From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] t3code-desktop: test browser and launcher paths in the wrapper
Date: Tue, 22 Dec 2026 07:12:35 +0000
Message-ID: <605884.patch.a60a93f11da9@nixpkgs.nixlore.dev>
In-Reply-To: <605884@nixpkgs.nixlore.dev>
References: <605884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605884/commits/a60a93f11da9568a89467a411dd86907dbd58285
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
Assisted-by: Cursor (Claude Opus 5.6)
---
 pkgs/by-name/t3/t3code-desktop/package.nix      | 11 +++++++++--
 pkgs/by-name/t3/t3code-desktop/wrapper-test.nix | 17 +++++++++++++++++
 2 files changed, 26 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/t3/t3code-desktop/wrapper-test.nix

diff --git a/pkgs/by-name/t3/t3code-desktop/package.nix b/pkgs/by-name/t3/t3code-desktop/package.nix
index 3bff13f9091d..61f4adc969e4 100644
--- a/pkgs/by-name/t3/t3code-desktop/package.nix
+++ b/pkgs/by-name/t3/t3code-desktop/package.nix
@@ -19,7 +19,7 @@ let
   );
   inherit (t3code-unwrapped) appName;
 in
-symlinkJoin {
+symlinkJoin (finalAttrs: {
   pname = "t3code-desktop";
   inherit (t3code-unwrapped) version;
   __structuredAttrs = true;
@@ -48,6 +48,13 @@ symlinkJoin {
     // {
       inherit (t3code-unwrapped) captureHelpers;
       unwrapped = t3code-unwrapped;
+    }
+    // lib.optionalAttrs (stdenv.hostPlatform.isLinux && cli ? browser) {
+      tests = cli.tests // {
+        wrapper = callPackage ./wrapper-test.nix {
+          desktop = finalAttrs.finalPackage;
+        };
+      };
     };
 
   meta = {
@@ -66,4 +73,4 @@ symlinkJoin {
       platforms
       ;
   };
-}
+})
diff --git a/pkgs/by-name/t3/t3code-desktop/wrapper-test.nix b/pkgs/by-name/t3/t3code-desktop/wrapper-test.nix
new file mode 100644
index 000000000000..1f336896c49a
--- /dev/null
+++ b/pkgs/by-name/t3/t3code-desktop/wrapper-test.nix
@@ -0,0 +1,17 @@
+{
+  desktop,
+  lib,
+  runCommand,
+}:
+
+runCommand "t3code-desktop-wrapper" { } ''
+  # Check the launcher's environment before Electron starts the app.
+  cat > check.cjs <<'JS'
+  const assert = require("node:assert/strict");
+  assert.equal(process.env.T3CODE_BROWSER_PATH, "${lib.getExe desktop.browser}");
+  assert.equal(process.env.T3CODE_DESKTOP_LAUNCHER_PATH, "${lib.getExe desktop}");
+  require("node:fs").writeFileSync(process.env.out, "");
+  process.exit(0);
+  JS
+  ELECTRON_RUN_AS_NODE=1 NODE_OPTIONS="--require=$PWD/check.cjs" ${lib.getExe desktop}
+''
