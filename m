From: "br4yd" <info@braydmedia.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ente-desktop: 1.7.27 -> 2.0.0
Date: Mon, 21 Dec 2026 21:22:05 +0000
Message-ID: <605720.patch.eb93d2857b64@nixpkgs.nixlore.dev>
In-Reply-To: <605720@nixpkgs.nixlore.dev>
References: <605720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605720/commits/eb93d2857b64f876f09072ff19b27f0960fce838
X-GitHub-Login: br4yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221212205.V4-rfbWB2ophmrRe_8lNuEC2CYMprxtJK9jsyVj3C48@z>

Changelog: https://github.com/ente/photos-desktop/releases/tag/v2.0.0
Related: https://github.com/NixOS/nixpkgs/pull/569544
Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/en/ente-desktop/package.nix | 84 ++++++++++++++++++++----
 1 file changed, 73 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index 020878e5b075..ea27cfc2aabb 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -10,19 +10,23 @@
   makeDesktopItem,
   rustPlatform,
 
+  cargo,
   electron_43,
   ente-web,
   ffmpeg,
   imagemagick,
   makeWrapper,
+  onnxruntime,
+  rustc,
   vips,
 
   wasm-bindgen-cli_0_2_125,
+  wasm-pack,
 
   nix-update-script,
 }:
 let
-  version = "1.7.27";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "ente";
@@ -35,7 +39,7 @@ let
     ];
 
     tag = "photos-desktop-v${version}";
-    hash = "sha256-H6ac1xcoQsxftREukIHpcYc8lFxnvmyxS9xNcr8H3/U=";
+    hash = "sha256-Px7R+Eya97YbmPJPp5PMCqW+vrpjlcqIKTv5bzVkHyQ=";
   };
 
   electron = electron_43;
@@ -50,14 +54,14 @@ let
     inherit src;
     name = "ente-desktop-web-cargo-deps";
     sourceRoot = "${src.name}/rust";
-    hash = "sha256-RWemVZmH/NAQ+yDv2jwLhpHZpcp8BK3lZ4GjHMVLGLA=";
+    hash = "sha256-fc3R66M8XC6qsyASxtdlTGC4gsVBsIc4ddAUM4K1AJI=";
   };
 
   webNpmDeps = fetchNpmDeps {
     inherit src;
     name = "ente-desktop-web-npm-deps";
     sourceRoot = "${src.name}/web";
-    hash = "sha256-iSqxANhb/DC/57Ltw4F9YKjTlJaAeZG3K4NrUN/+omA=";
+    hash = "sha256-PpXjKfh8nARayd26RhNtAvjZ8x7pZ7cT+QfjPTlcXiU=";
   };
 
   webApp =
@@ -72,6 +76,22 @@ let
         inherit version src;
         npmDeps = webNpmDeps;
         cargoDeps = webCargoDeps;
+
+        # The wasm package has been split into one workspace per app, which
+        # ente-web does not handle yet.
+        postPatch = ''
+          chmod -R u+w ../rust
+
+          substituteInPlace $(grep -lF "wasm-pack " packages/wasm/*/package.json) \
+            --replace-fail "wasm-pack " ${lib.escapeShellArg "${wasm-pack}/bin/wasm-pack "}
+
+          # The cast bindings disable reference-types and rebuild std with nightly
+          # `-Z build-std` to support Chromecast browsers. Within the desktop app
+          # they only run in Electron, so build them with the stable toolchain.
+          substituteInPlace packages/wasm/cast/package.json \
+            --replace-fail " -- -Z build-std=panic_abort,std" ""
+          rm ../rust/bindings/wasm/cast/.cargo/config.toml
+        '';
       };
 in
 buildNpmPackage (finalAttrs: {
@@ -80,25 +100,46 @@ buildNpmPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/desktop";
 
-  npmDepsHash = "sha256-qhimZHLD6mTUomZylLCyWWwPPi/m0VgjkMXGu2Wdkis=";
+  npmDepsHash = "sha256-cMTBXQaTN0UzhRgpIxjQ/MfRB3Z9MSbtmoK50fSC7z0=";
+
+  cargoDeps = webCargoDeps;
+  cargoRoot = "../rust";
 
   nativeBuildInputs = [
+    cargo
     imagemagick
     makeWrapper
+    rustPlatform.cargoSetupHook
+    rustc
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    autoPatchelfHook # for onnxruntime
+    autoPatchelfHook
     copyDesktopItems
   ];
 
   buildInputs = [
-    (lib.getLib stdenv.cc.cc) # for onnxruntime
+    (lib.getLib stdenv.cc.cc)
   ];
 
-  # Path to vips (otherwise it looks within the electron derivation)
+  # Path to vips, the N-API addon and onnxruntime (otherwise it looks within
+  # the electron derivation)
   postPatch = ''
-    substituteInPlace src/main/services/image.ts src/main.ts \
+    substituteInPlace src/main/services/{image,ml-native,workers}.ts src/main.ts \
       --replace-fail "process.resourcesPath" "\"${resourcesDir}\""
+
+    # The Rust workspace lives outside the `desktop` sourceRoot
+    chmod -R u+w ../rust
+
+    # Build the native addon with the vendored Rust dependencies.
+    substituteInPlace package.json \
+      --replace-fail '"npm run codegen:napi && tsc && electron-builder"' '"tsc && electron-builder"'
+    # Use the Nix-built addon and system libraries instead of downloading them.
+    substituteInPlace electron-builder.yml \
+      --replace-fail "beforeBuild: scripts/beforeBuild.js" "" \
+      --replace-fail "beforePack: scripts/beforePack.js" ""
+    substituteInPlace src/main/services/ml-native.ts \
+      --replace-fail "libonnxruntime.so.1.31.0" "libonnxruntime.so" \
+      --replace-fail "libonnxruntime.1.31.0.dylib" "libonnxruntime.dylib"
   '';
 
   preConfigure = ''
@@ -108,6 +149,18 @@ buildNpmPackage (finalAttrs: {
     chmod -R u+w ./electron_dist
   '';
 
+  preBuild = ''
+    npm exec -- napi build \
+      --manifest-path ../rust/bindings/napi/photos/Cargo.toml \
+      --target-dir ../rust/target \
+      --release --strip --platform --no-js \
+      --dts index.d.ts \
+      --output-dir rust-bindings
+
+    mkdir -p build/napi
+    cp rust-bindings/*.node build/napi/
+  '';
+
   npmBuildScript = "build-main";
 
   npmBuildFlags = [
@@ -150,7 +203,11 @@ buildNpmPackage (finalAttrs: {
     ''}
 
     ln -s ${vips}/bin/vips ${resourcesDir}/vips
-    ln -s ${ffmpeg}/bin/ffmpeg ${resourcesDir}/app.asar.unpacked/node_modules/ffmpeg-static/ffmpeg
+    mkdir -p ${resourcesDir}/ffmpeg ${resourcesDir}/onnxruntime
+    ln -s ${ffmpeg}/bin/ffmpeg ${resourcesDir}/ffmpeg/ffmpeg
+    ln -s ${lib.getLib onnxruntime}/lib ${resourcesDir}/onnxruntime/${
+      if stdenv.hostPlatform.isAarch64 then "arm64" else "x64"
+    }
 
     runHook postInstall
   '';
@@ -196,6 +253,11 @@ buildNpmPackage (finalAttrs: {
       Br1ght0ne
       wrench-exile-legacy
     ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
   };
 })
