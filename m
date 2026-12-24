From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ente-desktop: 1.7.27 -> 2.0.0
Date: Thu, 24 Dec 2026 22:58:15 +0000
Message-ID: <607076.patch.1f04b39ca12d@nixpkgs.nixlore.dev>
In-Reply-To: <607076@nixpkgs.nixlore.dev>
References: <607076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607076/commits/1f04b39ca12d671d0aee562872b67eea732d9075
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: GitHub Copilot:gpt-astra-6.2
---
 pkgs/by-name/en/ente-desktop/package.nix | 56 ++++++++++++++++++------
 1 file changed, 43 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index 020878e5b075..cd06982ed4c4 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -2,27 +2,32 @@
   lib,
   stdenv,
 
-  autoPatchelfHook,
+  aws-lc,
   buildNpmPackage,
+  cargo,
   copyDesktopItems,
   fetchFromGitHub,
   fetchNpmDeps,
   makeDesktopItem,
   rustPlatform,
+  rustc,
+  pkg-config,
 
   electron_43,
   ente-web,
   ffmpeg,
   imagemagick,
   makeWrapper,
+  onnxruntime,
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
@@ -35,7 +40,7 @@ let
     ];
 
     tag = "photos-desktop-v${version}";
-    hash = "sha256-H6ac1xcoQsxftREukIHpcYc8lFxnvmyxS9xNcr8H3/U=";
+    hash = "sha256-Px7R+Eya97YbmPJPp5PMCqW+vrpjlcqIKTv5bzVkHyQ=";
   };
 
   electron = electron_43;
@@ -50,14 +55,14 @@ let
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
@@ -72,6 +77,11 @@ let
         inherit version src;
         npmDeps = webNpmDeps;
         cargoDeps = webCargoDeps;
+        postPatch = ''
+          chmod -R u+w ../rust
+          substituteInPlace packages/wasm/{prelogin,photos}/package.json \
+            --replace-fail "wasm-pack build" "${lib.getExe wasm-pack} build"
+        '';
       };
 in
 buildNpmPackage (finalAttrs: {
@@ -80,24 +90,30 @@ buildNpmPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/desktop";
 
-  npmDepsHash = "sha256-qhimZHLD6mTUomZylLCyWWwPPi/m0VgjkMXGu2Wdkis=";
+  npmDepsHash = "sha256-cMTBXQaTN0UzhRgpIxjQ/MfRB3Z9MSbtmoK50fSC7z0=";
+  cargoDeps = webCargoDeps;
+  cargoRoot = "../rust";
 
   nativeBuildInputs = [
+    cargo
     imagemagick
     makeWrapper
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustc
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    autoPatchelfHook # for onnxruntime
     copyDesktopItems
   ];
 
-  buildInputs = [
-    (lib.getLib stdenv.cc.cc) # for onnxruntime
-  ];
+  buildInputs = [ aws-lc ];
 
-  # Path to vips (otherwise it looks within the electron derivation)
   postPatch = ''
-    substituteInPlace src/main/services/image.ts src/main.ts \
+    # Build the addon once, with the Nix toolchain, before compiling TypeScript.
+    substituteInPlace package.json \
+      --replace-fail 'npm run codegen:napi && tsc && electron-builder"' 'tsc && electron-builder"'
+    sed -i '/^beforeBuild:/d; /^beforePack:/d' electron-builder.yml
+    substituteInPlace src/main/services/{image,workers,ml-native}.ts src/main.ts \
       --replace-fail "process.resourcesPath" "\"${resourcesDir}\""
   '';
 
@@ -110,9 +126,18 @@ buildNpmPackage (finalAttrs: {
 
   npmBuildScript = "build-main";
 
+  preBuild = ''
+    npm exec -- napi build --manifest-path ../rust/bindings/napi/photos/Cargo.toml \
+      --target-dir "$TMPDIR/target" --release --platform --no-js \
+      --dts index.d.ts --output-dir rust-bindings
+    mkdir -p build/napi
+    cp rust-bindings/*.node build/napi/
+  '';
+
   npmBuildFlags = [
     "--"
     "--dir"
+    "--${stdenv.hostPlatform.node.arch}"
     "--c.electronDist=./electron_dist"
     "--c.electronVersion=${electron.version}"
   ]
@@ -150,7 +175,12 @@ buildNpmPackage (finalAttrs: {
     ''}
 
     ln -s ${vips}/bin/vips ${resourcesDir}/vips
-    ln -s ${ffmpeg}/bin/ffmpeg ${resourcesDir}/app.asar.unpacked/node_modules/ffmpeg-static/ffmpeg
+    mkdir -p ${resourcesDir}/ffmpeg ${resourcesDir}/onnxruntime/${stdenv.hostPlatform.node.arch}
+    ln -s ${ffmpeg}/bin/ffmpeg ${resourcesDir}/ffmpeg/ffmpeg
+    ln -s ${lib.getLib onnxruntime}/lib/libonnxruntime${stdenv.hostPlatform.extensions.sharedLibrary} \
+      ${resourcesDir}/onnxruntime/${stdenv.hostPlatform.node.arch}/${
+        if stdenv.hostPlatform.isDarwin then "libonnxruntime.1.31.0.dylib" else "libonnxruntime.so.1.31.0"
+      }
 
     runHook postInstall
   '';
