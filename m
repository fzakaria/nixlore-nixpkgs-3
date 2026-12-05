From: "gamebeaker" <play4freenew@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modelio: 5.4.1 -> 6.2.0
Date: Sat, 05 Dec 2026 17:54:41 +0000
Message-ID: <598047.patch.b6762e758ee8@nixpkgs.nixlore.dev>
In-Reply-To: <598047@nixpkgs.nixlore.dev>
References: <598047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598047/commits/b6762e758ee88e1898dfa17b77902184074aab46
X-GitHub-Login: gamebeaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modelio/package.nix | 139 +++++++++++++++-------------
 1 file changed, 73 insertions(+), 66 deletions(-)

diff --git a/pkgs/by-name/mo/modelio/package.nix b/pkgs/by-name/mo/modelio/package.nix
index dad1c78bd655..9f90cdb2f9b2 100644
--- a/pkgs/by-name/mo/modelio/package.nix
+++ b/pkgs/by-name/mo/modelio/package.nix
@@ -1,56 +1,58 @@
 {
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  dpkg,
-  makeWrapper,
+  alsa-lib,
   autoPatchelfHook,
-  wrapGAppsHook3,
-  gtk3,
+  copyDesktopItems,
+  fetchurl,
   glib,
+  glib-networking,
+  gsettings-desktop-schemas,
+  gtk3,
+  imagemagick,
+  lib,
   libsecret,
   libx11,
   libxtst,
-  openjdk11,
+  makeDesktopItem,
+  makeWrapper,
+  openjdk21,
+  stdenvNoCC,
   webkitgtk_4_1,
-  glib-networking,
-  imagemagick,
+  wrapGAppsHook3,
 }:
 
 let
-  # SWT 3.120 hardcodes dlopen("libwebkit2gtk-4.0.so.37") but nixpkgs
-  # only ships webkitgtk_4_1 (soname libwebkit2gtk-4.1.so.0).
-  webkitCompat = stdenvNoCC.mkDerivation {
-    name = "webkitgtk-4.0-compat";
-    dontUnpack = true;
-    installPhase = ''
-      mkdir -p $out/lib
-      ln -s ${webkitgtk_4_1}/lib/libwebkit2gtk-4.1.so.0 $out/lib/libwebkit2gtk-4.0.so.37
-    '';
+  # the icon from updstream is wrong for linux, downloading the windows icon
+  customIcon = fetchurl {
+    url = "https://raw.githubusercontent.com/ModelioOpenSource/Modelio/d3c773fea6b00d14bee28913e980cbeb6f691da5/products/opensource/icons/modelio.ico";
+    hash = "sha256-pd30jOhaV1CT+PGxVNbHGgkYJ5m498Ktnqd/l/RggC8=";
   };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "modelio";
-  version = "5.4.1";
-  # Using .deb package instead of building from source as the build process uses eclipse gui as a necessary build step.
+  # Using .tgz package instead of building from source as the build process uses eclipse gui as a necessary build step.
   # Building from source steps: https://github.com/ModelioOpenSource/Modelio/wiki/Build-Modelio-Index
   # I was unsuccessful in the attempt to build it via cli.
+  version = "6.2.0";
+
   src = fetchurl {
-    url = "https://github.com/ModelioOpenSource/Modelio/releases/download/v${finalAttrs.version}/modelio-open-source-${finalAttrs.version}_amd64.deb";
-    hash = "sha256-cg7ruIYpOgz2nfax37M8sUs89Qvbb5PMudyR0ZNiURo=";
+    url = "https://github.com/ModelioOpenSource/Modelio/releases/download/v${finalAttrs.version}/Modelio-Open-Source-${finalAttrs.version}_64_Linux.tgz";
+    hash = "sha256-cOjHlwOUGkrkK6aZR4HmO7NHqpTgCAnQ+byrsndsqgQ=";
   };
 
   nativeBuildInputs = [
-    dpkg
-    makeWrapper
     autoPatchelfHook
-    wrapGAppsHook3
+    copyDesktopItems
     imagemagick
+    makeWrapper
+    wrapGAppsHook3
   ];
 
   buildInputs = [
-    gtk3
+    alsa-lib
     glib
+    glib-networking
+    gsettings-desktop-schemas
+    gtk3
     libsecret
     libx11
     libxtst
@@ -58,69 +60,74 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   strictDeps = true;
   __structuredAttrs = true;
-
-  unpackPhase = ''
-    runHook preUnpack
-    dpkg-deb --extract $src .
-    runHook postUnpack
-  '';
-
   dontConfigure = true;
   dontBuild = true;
+  dontWrapGApps = true;
+
+  # upstream no doesn't provides a .desktop file
+  desktopItems = [
+    (makeDesktopItem {
+      name = "modelio";
+      comment = "An Integrated Model-Driven Development Environment (MDA)";
+      exec = "modelio";
+      icon = "modelio";
+      terminal = false;
+      categories = [
+        "GTK"
+        "Development"
+        "IDE"
+      ];
+      keywords = [
+        "UML"
+        "Modeler"
+      ];
+      desktopName = "Modelio Open Source ${finalAttrs.version}";
+    })
+  ];
 
   installPhase = ''
     runHook preInstall
 
-    rm -rf usr/lib/modelio-open-source5.4/jre
+    rm -rf /jre
 
     mkdir -p $out/opt/modelio $out/bin
-    cp -r usr/lib/modelio-open-source5.4/* $out/opt/modelio
+    cp -r * $out/opt/modelio
 
     # Remove upstream's blanket TLS error suppression
     substituteInPlace $out/opt/modelio/modelio.ini \
       --replace-fail "-Dorg.eclipse.swt.internal.webkitgtk.ignoretlserrors=true" ""
 
-    # change dark theme to light theme as the text isn't readable in dark themes GTK_THEME "Adwaita:light" isn't enough
-    # https://github.com/ModelioOpenSource/Modelio/issues/59
-    cp $out/opt/modelio/plugins/org.eclipse.ui.themes_1.2.1200.v20201112-1139/css/{e4_basestyle,e4-dark_linux}.css
+    mkdir -p $out/share/pixmaps
+    # get the largest png saved in the .ico file
+    magick "${customIcon}[5]" \
+       $out/share/pixmaps/modelio.png
+
+    for size in 16 32 48 64 128 256; do
+      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+      magick -background none $out/share/pixmaps/modelio.png -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/modelio.png
+    done
+
+    runHook postInstall
+  '';
 
-    # --set GTK_THEME "Adwaita:light" as the text isn't readable in dark themes
-    # https://github.com/ModelioOpenSource/Modelio/issues/59
+  preFixup = ''
     makeWrapper $out/opt/modelio/modelio $out/bin/modelio \
-      --prefix PATH : "${openjdk11}/bin" \
-      --set JAVA_HOME "${openjdk11.home}" \
-      --set GDK_BACKEND "x11" \
-      --set GTK_THEME "Adwaita:light" \
-      --set SWT_GTK3 "1" \
+      "''${gappsWrapperArgs[@]}" \
+      --prefix PATH : "${openjdk21}/bin" \
+      --set JAVA_HOME "${openjdk21.home}" \
+      --set WEBKIT_DISABLE_COMPOSITING_MODE "1" \
+      --set WEBKIT_DISABLE_DMABUF_RENDERER "1" \
+      --set GTK_THEME "Adwaita" \
       --set SWT_WEBKIT2 "1" \
       --set UBUNTU_MENUPROXY "0" \
       --set LIBOVERLAY_SCROLLBAR "0" \
-      --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules" \
       --prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
           gtk3
           glib
-          webkitCompat
-          glib-networking
+          webkitgtk_4_1
         ]
       }"
-
-    mkdir -p $out/share/applications
-    cp usr/share/applications/modelio-open-source5.4.desktop $out/share/applications/modelio.desktop
-    substituteInPlace $out/share/applications/modelio.desktop \
-      --replace-fail "Exec=/usr/bin/modelio-open-source5.4" "Exec=$out/bin/modelio" \
-      --replace-fail "Icon=modelio-open-source5.4" "Icon=modelio"
-
-    mkdir -p $out/share/icons/hicolor/scalable/apps
-    cp usr/share/icons/hicolor/scalable/apps/modelio-open-source5.4.svg \
-       $out/share/icons/hicolor/scalable/apps/modelio.svg
-
-    for size in 16 32 48 64 128 256 512; do
-      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
-      magick -background none $out/share/icons/hicolor/scalable/apps/modelio.svg -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/modelio.png
-    done
-
-    runHook postInstall
   '';
 
   meta = {
