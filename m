From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yarn-zpm: add fetch test
Date: Tue, 22 Dec 2026 08:02:01 +0000
Message-ID: <605899.patch.35a31cfa0bd6@nixpkgs.nixlore.dev>
In-Reply-To: <605899@nixpkgs.nixlore.dev>
References: <605899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605899/commits/35a31cfa0bd604c5f986eceaa03de0cf18270967
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarn-zpm/package.nix | 68 +++++++++++++++++++---------
 1 file changed, 46 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ya/yarn-zpm/package.nix b/pkgs/by-name/ya/yarn-zpm/package.nix
index bd187a94ab08..3fb62004548b 100644
--- a/pkgs/by-name/ya/yarn-zpm/package.nix
+++ b/pkgs/by-name/ya/yarn-zpm/package.nix
@@ -4,7 +4,6 @@
   gitMinimal,
   jq,
   nix-update-script,
-  runCommand,
   rustPlatform,
   versionCheckHook,
   stdenv,
@@ -12,6 +11,8 @@
   aws-lc,
   cacert,
   rust-jemalloc-sys,
+  testers,
+  darwin,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -64,25 +65,30 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
-    tests = {
-      simple-test =
-        runCommand "yarn-zpm-simple-test"
-          {
-            env = finalAttrs.env;
-            nativeBuildInputs = [
-              jq
-              gitMinimal
-              finalAttrs.finalPackage
-            ];
-          }
-          ''
-            export HOME=$(mktemp -d)
-            git config --global user.name nixbld
-            git config --global user.email nixbld@localhost
-            cat > .yarnrc.yml <<EOF
-            nodeLinker: node-modules
-            EOF
-            export YARN_ENABLE_TELEMETRY=0
+    tests =
+      let
+        commonTestInputs = [
+          gitMinimal
+          finalAttrs.finalPackage
+        ];
+        commonTestSetup = ''
+          export HOME=$(mktemp -d)
+          git config --global user.name nixbld
+          git config --global user.email nixbld@localhost
+          cat > .yarnrc.yml <<EOF
+          nodeLinker: node-modules
+          EOF
+          export YARN_ENABLE_TELEMETRY=0
+        '';
+      in
+      {
+        offline-test = testers.runCommand {
+          name = "yarn-zpm-no-node-test";
+          env = finalAttrs.env;
+          nativeBuildInputs = commonTestInputs ++ [
+            jq
+          ];
+          script = commonTestSetup + ''
             yarn init --no-node-version
             jq -e '.packageManager == "yarn@${finalAttrs.finalPackage.version}.local"' package.json
             jq '. + {workspaces: ["workspace-test"]}' package.json > package.json.tmp
@@ -94,7 +100,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
             diff -u <(yarn workspaces list) - <<< $'.\nworkspace-test'
             touch $out
           '';
-    };
+        };
+
+        fetch-test = testers.runCommand {
+          name = "yarn-zpm-fetch-test";
+          hash = "sha256-2P7BT6D7HpGn4vazbHAJ9Jyc/2LcKrB4/yYzZTH97AM=";
+          env = finalAttrs.env;
+          nativeBuildInputs = commonTestInputs;
+          script =
+            commonTestSetup
+            + lib.optionalString stdenv.hostPlatform.isDarwin ''
+              export DYLD_INSERT_LIBRARIES=${darwin.resolvconf-shim}/lib/resolvconf-shim.dylib
+            ''
+            + ''
+              yarn init --no-node-version
+              yarn add express@5.3.0
+              cp -r node_modules/express $out
+            '';
+        };
+      };
   };
 
   meta = {
@@ -102,7 +126,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://yarn6.netlify.app";
     changelog = "https://github.com/yarnpkg/zpm/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
-    platforms = with lib.platforms; linux ++ darwin;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ DimitarNestorov ];
     mainProgram = "yarn";
   };
