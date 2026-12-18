From: "Ruixi-rebirth" <ruixirebirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] binance: use nixpkgs electron
Date: Fri, 18 Dec 2026 16:32:03 +0000
Message-ID: <604289.patch.958a62fd856c@nixpkgs.nixlore.dev>
In-Reply-To: <604289@nixpkgs.nixlore.dev>
References: <604289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604289/commits/958a62fd856c06566c2cc1552d6b36c7491c70e9
X-GitHub-Login: Ruixi-rebirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218163203.JhBWLmWC8fnWxNelCze8oHijtHyzasnyWVGI3jgWQIc@z>

Assisted-by: Antigravity (gemini-4-neon)
---
 pkgs/by-name/bi/binance/package.nix | 57 +++++++----------------------
 1 file changed, 13 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/bi/binance/package.nix b/pkgs/by-name/bi/binance/package.nix
index f5503016a21b..34d443816407 100644
--- a/pkgs/by-name/bi/binance/package.nix
+++ b/pkgs/by-name/bi/binance/package.nix
@@ -5,22 +5,14 @@
   dpkg,
   autoPatchelfHook,
   makeWrapper,
-  wrapGAppsHook3,
   writeShellApplication,
   curl,
   gnused,
   common-updater-scripts,
-  procps,
-  alsa-lib,
-  at-spi2-core,
-  gtk3,
-  libgbm,
-  libglvnd,
-  libnotify,
+  electron,
+  glib,
   libsecret,
-  libxscrnsaver,
-  libxtst,
-  nss,
+  procps,
   xdg-utils,
   commandLineArgs ? "",
 }:
@@ -38,58 +30,31 @@ stdenv.mkDerivation (finalAttrs: {
     dpkg
     autoPatchelfHook
     makeWrapper
-    wrapGAppsHook3
   ];
 
   buildInputs = [
     stdenv.cc.cc.lib
-    alsa-lib
-    at-spi2-core
-    gtk3
-    libgbm
+    glib
     libsecret
-    libxscrnsaver
-    libxtst
-    nss
-  ];
-
-  runtimeDependencies = [
-    libnotify
-  ];
-
-  # autoPatchelfHook only adds runtimeDependencies to dynamic executables,
-  # not to shared libraries. libGLESv2.so dlopens libGL.so.1 and libEGL.so.1
-  # from libglvnd, so add libglvnd to its RUNPATH via appendRunpaths.
-  appendRunpaths = lib.makeLibraryPath [
-    libglvnd
   ];
 
   strictDeps = true;
   __structuredAttrs = true;
   dontConfigure = true;
   dontBuild = true;
-  dontWrapGApps = true;
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin $out/lib/binance $out/share
-    cp -r opt/Binance/* $out/lib/binance/
+    mkdir -p $out/bin $out/share/binance
+    cp -r opt/Binance/resources/app.asar opt/Binance/resources/app.asar.unpacked $out/share/binance/
     cp -r usr/share/* $out/share/
 
-    # Disable built-in auto-updater.
-    rm -f "$out/lib/binance/resources/app-update.yml" \
-      "$out/lib/binance/resources/package-type"
-
     substituteInPlace "$out/share/applications/binance.desktop" \
       --replace-fail "/opt/Binance/binance" "$out/bin/binance"
 
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    makeWrapper "$out/lib/binance/binance" "$out/bin/binance" \
-      "''${gappsWrapperArgs[@]}" \
+    makeWrapper "${lib.getExe electron}" "$out/bin/binance" \
+      --add-flags "$out/share/binance/app.asar" \
       --suffix PATH : "${
         lib.makeBinPath [
           # Used at runtime for periodic resource monitoring
@@ -98,7 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
         ]
       }" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-      --add-flags ${lib.escapeShellArg commandLineArgs}
+      --add-flags ${lib.escapeShellArg commandLineArgs} \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1
+
+    runHook postInstall
   '';
 
   passthru.updateScript = lib.getExe (writeShellApplication {
@@ -114,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
       update-source-version "''${UPDATE_NIX_ATTR_PATH:-binance}" "$version"
     '';
   });
+
   meta = {
     description = "Binance desktop application";
     homepage = "https://www.binance.com/";
