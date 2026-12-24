From: "L.Kamadadze" <lasha@kamadadze.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sable-desktop: add aarch64-darwin support
Date: Thu, 24 Dec 2026 13:33:04 +0000
Message-ID: <606916.patch.9c53997ec910@nixpkgs.nixlore.dev>
In-Reply-To: <606916@nixpkgs.nixlore.dev>
References: <606916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606916/commits/9c53997ec910a8d7e6f95856039094336c538a94
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/sa/sable-desktop/package.nix | 57 +++++++++++++++--------
 1 file changed, 38 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/sa/sable-desktop/package.nix b/pkgs/by-name/sa/sable-desktop/package.nix
index 0b0f22c23124..cc198d166ea6 100644
--- a/pkgs/by-name/sa/sable-desktop/package.nix
+++ b/pkgs/by-name/sa/sable-desktop/package.nix
@@ -4,6 +4,7 @@
   autoPatchelfHook,
   aws-lc,
   cargo,
+  darwin,
   electron_45,
   libpulseaudio,
   makeBinaryWrapper,
@@ -21,6 +22,8 @@
 
 let
   electron = electron_45;
+  inherit (stdenv.hostPlatform) isDarwin isLinux;
+  resourcesDir = if isDarwin then "Electron.app/Contents/Resources" else "resources";
 in
 stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
@@ -35,24 +38,29 @@ stdenv.mkDerivation (finalAttrs: {
     ;
 
   nativeBuildInputs = [
-    autoPatchelfHook
     makeBinaryWrapper
     nodejs-slim
     pkg-config
     pnpm_12
     pnpmConfigHook
-    rustPlatform.bindgenHook
     rustPlatform.cargoSetupHook
     cargo
     rustc
-  ];
+  ]
+  ++ lib.optionals isLinux [
+    autoPatchelfHook
+    rustPlatform.bindgenHook
+  ]
+  ++ lib.optionals isDarwin [ darwin.sigtool ];
 
   buildInputs = [
     aws-lc
+    sqlcipher
+  ]
+  ++ lib.optionals isLinux [
     libpulseaudio
     openssl
     pipewire
-    sqlcipher
   ];
 
   env = {
@@ -65,6 +73,9 @@ stdenv.mkDerivation (finalAttrs: {
     # store paths in the autostart entry break after an update and garbage collection
     substituteInPlace electron/src/linux-schemes.ts \
       --replace-fail "process.execPath, resolve(app.getAppPath())" "'sable'"
+
+    # only runs on darwin, where sigtool's codesign has no --deep
+    substituteInPlace electron/after-pack.mjs --replace-fail "'--deep', " ""
   '';
 
   buildPhase = ''
@@ -73,7 +84,10 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r --no-preserve=mode ${sable-next-unwrapped} dist
     cp -r ${electron.dist} electron-dist
     chmod -R u+w electron-dist
-    pnpm --dir electron package --linux --dir \
+    # after-pack.mjs signs the darwin bundle, so edit its resources first
+    rm electron-dist/${resourcesDir}/default_app.asar
+    echo nix > electron-dist/${resourcesDir}/package-type
+    pnpm --dir electron package --dir \
       -c.electronDist="$PWD/electron-dist" \
       -c.electronVersion=${electron.version} \
       -c.extraMetadata.autoUpdate=false
@@ -83,26 +97,29 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-
-    mkdir -p $out/share/sable
-    cp -r electron/release/linux*-unpacked/resources/. $out/share/sable
-    rm $out/share/sable/{app-update.yml,default_app.asar}
-    echo nix > $out/share/sable/package-type
+  ''
+  + lib.optionalString isDarwin ''
+    mkdir -p $out/Applications
+    mv electron/release/mac*/Sable.app $out/Applications
+    makeBinaryWrapper $out/Applications/Sable.app/Contents/MacOS/Sable $out/bin/sable
+  ''
+  + lib.optionalString isLinux ''
+    mkdir $out
+    cp -r electron/release/linux*-unpacked/share $out
+    cp -r electron/release/linux*-unpacked/resources $out/share/sable
+    rm $out/share/sable/app-update.yml
 
     makeBinaryWrapper ${lib.getExe electron} $out/bin/sable \
       --add-flags $out/share/sable/app.asar \
       --set-default ELECTRON_FORCE_IS_PACKAGED 1
-
-    install -Dm644 packaging/flatpak/moe.sable.client.desktop -t $out/share/applications
-    install -Dm644 packaging/flatpak/moe.sable.client.metainfo.xml -t $out/share/metainfo
-    for size in 32 64 128 256; do
-      install -Dm644 packaging/flatpak/icons/''${size}x''${size}.png \
-        $out/share/icons/hicolor/''${size}x''${size}/apps/moe.sable.client.png
-    done
-
+  ''
+  + ''
     runHook postInstall
   '';
 
+  # stripping breaks the bundle signature
+  dontStrip = isDarwin;
+
   meta = {
     description = "Matrix desktop client with a Rust core and a Svelte interface";
     inherit (sable-next-unwrapped.meta) homepage changelog license;
@@ -115,13 +132,15 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     sourceProvenance = with lib.sourceTypes; [
       fromSource
-      # venmic ships as a prebuilt node module
+      # venmic on linux and the bundled Electron on darwin are prebuilt
       binaryNativeCode
     ];
     mainProgram = "sable";
+    mainDarwinApp = "Sable.app";
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
+      "aarch64-darwin"
     ];
   };
 })
