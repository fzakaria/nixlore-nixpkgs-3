From: "ern775" <eren.demir2479090@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dopamine: 3.0.9 -> 3.0.13
Date: Mon, 21 Dec 2026 12:33:59 +0000
Message-ID: <605499.patch.ba2e28f1267b@nixpkgs.nixlore.dev>
In-Reply-To: <605499@nixpkgs.nixlore.dev>
References: <605499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605499/commits/ba2e28f1267becf20a4ccda11c749456f7c6b8e9
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dopamine/package.nix | 79 +++++++++-------------------
 1 file changed, 26 insertions(+), 53 deletions(-)

diff --git a/pkgs/by-name/do/dopamine/package.nix b/pkgs/by-name/do/dopamine/package.nix
index 4d9a4819a83f..7170441c109c 100644
--- a/pkgs/by-name/do/dopamine/package.nix
+++ b/pkgs/by-name/do/dopamine/package.nix
@@ -3,36 +3,22 @@
   stdenv,
   fetchFromGitHub,
   buildNpmPackage,
-  electron_43,
+  electron,
   python3,
   xcodebuild,
 }:
-let
-  electron = electron_43;
-in
 buildNpmPackage (finalAttrs: {
   pname = "dopamine";
-  version = "3.0.9";
+  version = "3.0.13";
 
   src = fetchFromGitHub {
     owner = "digimezzo";
     repo = "dopamine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2I/xGuBFGtSCKWaM5J574tk1c1yxgCo1fnJr/uGPq2c=";
+    hash = "sha256-3Llxe2UXJip+5Y/tziUFtQU8l/yOubUcyHE/uhaVnKI=";
   };
 
-  patches = [
-    # register-scheme contains install scripts, but has no lockfile
-    ./remove-register-scheme.patch
-
-    # fixes node-addon-api errors with aarch64-darwin
-    ./update-node-addon-api.patch
-
-    # bump better-sqlite3 to work with electron 41
-    ./bump-better-sqlite3.patch
-  ];
-
-  npmDepsHash = "sha256-LaHqS36bMN/kkb6+3GpmTOTAEaEMH3yy04jM3OfR+1k=";
+  npmDepsHash = "sha256-XIHLdFP0szu76/0HdLhY+dDBdm1druDfX4db2zwKqQI=";
 
   nativeBuildInputs = [
     (python3.withPackages (ps: with ps; [ distutils ]))
@@ -41,51 +27,38 @@ buildNpmPackage (finalAttrs: {
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
-  buildPhase = ''
-    runHook preBuild
-
-    # needed for better-sqlite3 rebuild
+  preBuild = ''
+    # build better-sqlite3 against electron headers
     export npm_config_nodedir="${electron.headers}"
-    export npm_config_target="${electron.version}"
-
-    npm rebuild --verbose --no-progress --offline
+    npm run build-release --prefix node_modules/better-sqlite3
 
     # reduce better-sqlite3 size
     pushd node_modules/better-sqlite3
-    rm -rf src deps build/{deps,Release/{.deps,obj,obj.target,test_extension.node}}
+    rm -rf prebuilds src deps build/{deps,Release/{.deps,obj,obj.target,test_extension.node}}
     popd
+  '';
 
-    npm run build:prod
+  buildPhase = ''
+    runHook preBuild
+
+    npm run build:prod -- --progress=false
 
     # otherwise angular uses up ~150MB space
     rm -rf .angular
 
-    ${
-      if stdenv.hostPlatform.isDarwin then
-        ''
-          cp -r ${electron.dist}/Electron.app ./
-          find ./Electron.app -name 'Info.plist' -exec chmod +rw {} \;
-
-          npm exec electron-builder -- \
-            --dir \
-            -c.npmRebuild=false \
-            -c.mac.identity=null \
-            -c.electronDist=./ \
-            -c.electronVersion=${electron.version} \
-            -c.extraMetadata.version=v${finalAttrs.version} \
-            --config electron-builder.config.js
-        ''
-      else
-        ''
-          npm exec electron-builder -- \
-            --dir \
-            -c.npmRebuild=false \
-            -c.electronDist=${electron.dist} \
-            -c.electronVersion=${electron.version} \
-            -c.extraMetadata.version=v${finalAttrs.version} \
-            --config electron-builder.config.js
-        ''
-    }
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      cp -r ${electron.dist}/Electron.app ./
+      find ./Electron.app -name 'Info.plist' -exec chmod +rw {} \;
+    ''}
+
+    npm exec electron-builder -- \
+      --dir \
+      -c.npmRebuild=false \
+      -c.electronDist=${if stdenv.hostPlatform.isDarwin then "./" else electron.dist} \
+      -c.electronVersion=${electron.version} \
+      -c.extraMetadata.version=v${finalAttrs.version} \
+      ${lib.optionalString stdenv.hostPlatform.isDarwin "-c.mac.identity=null"} \
+      --config electron-builder.config.js
 
     runHook postBuild
   '';
