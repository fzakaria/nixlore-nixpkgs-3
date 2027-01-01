From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] n8n: 2.39.6 -> 2.50.20
Date: Fri, 01 Jan 2027 14:46:56 +0000
Message-ID: <610179.patch.7e570f21055a@nixpkgs.nixlore.dev>
In-Reply-To: <610179@nixpkgs.nixlore.dev>
References: <610179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610179/commits/7e570f21055af841f24adc564e6b7a5d8a6c0219
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit fb484f713ff7554a68272723fd79ef4c4d9e8a6b)
---
 pkgs/by-name/n8/n8n/package.nix | 40 ++++++++++++++++++++++++++-------
 1 file changed, 32 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index 90aefea770fa..497412941cf4 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -3,8 +3,9 @@
   lib,
   nixosTests,
   fetchFromGitHub,
+  fetchpatch,
   nodejs,
-  pnpm_11,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   python3,
@@ -24,28 +25,47 @@ let
       websockets
     ]
   );
+  pnpm =
+    if stdenv.hostPlatform.isDarwin then
+      # TODO: remove once pnpm_12 includes https://github.com/pnpm/pnpm/pull/17757
+      pnpm_12.overrideAttrs (old: {
+        patches = old.patches ++ [
+          (fetchpatch {
+            name = "fix-bin-shims-in-darwin-sandbox.patch";
+            url = "https://github.com/pnpm/pnpm/commit/eb9efbdf93e284df2783efc8249f4fffe6c68664.patch?full_index=1";
+            includes = [ "pnpm/crates/cmd-shim/src/shim/sh.rs" ];
+            hash = "sha256-chQNGtWALr9A/UKdScoJD5REgb95/2Bs5x1FgkdQtP8=";
+          })
+        ];
+      })
+    else
+      pnpm_12;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "n8n";
-  version = "2.39.6";
+  version = "2.50.20";
 
   src = fetchFromGitHub {
     owner = "n8n-io";
     repo = "n8n";
     tag = "n8n@${finalAttrs.version}";
-    hash = "sha256-fmo0xL6IF6J+D5ZamkoBXyZ4Q8s3l5MeBWaXc39OsTU=";
+    hash = "sha256-6bxXZcvg17hi4WWIlIm0iI/rvHz0kkxx4SfuXKcVn8A=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
-    fetcherVersion = 4;
-    hash = "sha256-yL95w+Jd5I5R6r/qNihvAJ4MX2LMyS9ICZzJnLxHR4s=";
+    inherit pnpm;
+    fetcherVersion = 5;
+    hash = "sha256-gGRgGwYWcrKzbmXaXxbnr0O6U4+hSBDfstDqOHa5EgQ=";
   };
 
+  # n8n stopped hoisting; without it, peer deps of workspace packages (e.g. zod for
+  # packages/workflow) don't resolve outside upstream's `pnpm deploy` closure
+  pnpmInstallFlags = [ "--shamefully-hoist" ];
+
   nativeBuildInputs = [
     pnpmConfigHook
-    pnpm_11
+    pnpm
     python3 # required to build sqlite3 bindings
     node-gyp # required to build sqlite3 bindings
     makeWrapper
@@ -88,7 +108,11 @@ stdenv.mkDerivation (finalAttrs: {
     rm node_modules/.modules.yaml
     rm packages/nodes-base/dist/types/nodes.json
 
-    CI=true pnpm --ignore-scripts prune --prod -w
+    CI=true pnpm --offline --config.minimum-release-age=0 --shamefully-hoist --ignore-scripts prune --prod -w
+    # prune re-imports sqlite3 from the store, without the bindings built above
+    pushd packages/cli/node_modules/sqlite3
+    npm_config_sqlite=${lib.getDev sqlite} node-gyp rebuild
+    popd
     find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
     rm -rf node_modules/.pnpm/{typescript*,prettier*}
     shopt -s globstar
