From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paseo: 0.22.4 -> 0.23.2
Date: Sat, 02 Jan 2027 14:52:24 +0000
Message-ID: <610649.patch.837500eafc4e@nixpkgs.nixlore.dev>
In-Reply-To: <610649@nixpkgs.nixlore.dev>
References: <610649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610649/commits/837500eafc4ec979b620b6cf6b111d8dfeacae55
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getpaseo/paseo/compare/v0.22.4...v0.23.2

Changelog: https://github.com/getpaseo/paseo/blob/refs/tags/v0.23.2/CHANGELOG.md

Assisted-By: GPT-6.2 Sol medium in pi/1.12.0
(cherry picked from commit bbc712d4488c28ffb3abe5564b4aab45aaa16b65)
---
 pkgs/by-name/pa/paseo/desktop.nix | 10 ++++++++--
 pkgs/by-name/pa/paseo/package.nix | 22 ++++++++++++----------
 2 files changed, 20 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/desktop.nix b/pkgs/by-name/pa/paseo/desktop.nix
index 3548e76a7846..b1541050eae3 100644
--- a/pkgs/by-name/pa/paseo/desktop.nix
+++ b/pkgs/by-name/pa/paseo/desktop.nix
@@ -70,8 +70,14 @@ buildNpmPackage {
 
     npm run postinstall
 
-    npm_config_build_from_source=true npm_config_nodedir=${nodejs} \
-      npm rebuild node-pty --workspace @getpaseo/server
+    # Bypass npm's install-script policy and prevent fallback to a bundled binary.
+    (
+      nodePty=$(node -p 'require("node:path").dirname(require.resolve("node-pty/package.json", { paths: ["./packages/server"] }))')
+      cd "$nodePty"
+      rm -rf prebuilds
+      node "$npm_config_node_gyp" rebuild
+      node scripts/post-install.js
+    )
 
     npm run build:server
     npm run build --workspace @getpaseo/expo-two-way-audio
diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 4facbcf423ba..7e509c02ec67 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.22.4";
+  version = "0.23.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,13 +23,13 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VAvPVEfpJxt+1iOPOGrpZCbGtD+1HdnvSl5Li3sTR3c=";
+    hash = "sha256-zWVibxqoNFmB2qrE+LRzcb/JHlO5qkfyBDjbjTF4AQw=";
   };
 
   nodejs = nodejs_26;
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-aOguiIDlmPC1+qQ5M8bsI3ZKpRCo/G4eX9/FRwcQCBA=";
+  npmDepsHash = "sha256-PpmmLe2yIOEi50VavueDGnPzsPeJVquwjs4N9UT2KwE=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 
@@ -53,8 +53,14 @@ buildNpmPackage (finalAttrs: {
 
     npm run postinstall
 
-    npm_config_build_from_source=true npm_config_nodedir=${finalAttrs.nodejs} \
-      npm rebuild node-pty --workspace @getpaseo/server
+    # Bypass npm's install-script policy and prevent fallback to a bundled binary.
+    (
+      nodePty=$(node -p 'require("node:path").dirname(require.resolve("node-pty/package.json", { paths: ["./packages/server"] }))')
+      cd "$nodePty"
+      rm -rf prebuilds
+      node "$npm_config_node_gyp" rebuild
+      node scripts/post-install.js
+    )
 
     npm run build:server
     npm run build:daemon-web-ui
@@ -65,7 +71,7 @@ buildNpmPackage (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    # Compute the daemon's runtime closure by static module-graph tracing
+    # The trace also includes node-pty's selected native addon and helper files.
     mkdir -p $out/lib/paseo
     node scripts/trace-daemon.mjs > daemon-files.txt
 
@@ -79,10 +85,6 @@ buildNpmPackage (finalAttrs: {
     cp packages/server/dist/server/server/exports.js \
       $out/lib/paseo/packages/server/dist/server/server/
 
-    nodePty=packages/server/node_modules/node-pty
-    mkdir -p "$out/lib/paseo/$nodePty/build"
-    cp -a "$nodePty/build/Release" "$out/lib/paseo/$nodePty/build/"
-
     # Root package.json lets node resolve the workspace layout when the
     # CLI/server bin starts from $out.
     cp package.json $out/lib/paseo/
