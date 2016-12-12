From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mendeley: 1.16.3 -> 1.17.6
Date: Mon, 12 Dec 2016 10:34:52 +0000
Message-ID: <21093.patch.c23d7dda4732@nixpkgs.nixlore.dev>
In-Reply-To: <21093@nixpkgs.nixlore.dev>
References: <21093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21093/commits/c23d7dda4732be2a929ef61115fe254ee2f1b6b1
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/mendeley/default.nix | 57 +++++++++++++++----
 1 file changed, 47 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/office/mendeley/default.nix b/pkgs/applications/office/mendeley/default.nix
index 0ae0732da27f..248e9ce5039f 100644
--- a/pkgs/applications/office/mendeley/default.nix
+++ b/pkgs/applications/office/mendeley/default.nix
@@ -1,6 +1,8 @@
 { fetchurl, stdenv, dpkg, makeWrapper, which
-, gcc, orc, xorg, qt4, zlib
-, ...}:
+, alsaLib, dbus, expat, fontconfig, freetype, gcc, glib, libcap
+, orc, libxml2, libxslt, nss, nspr, sqlite, xorg, zlib
+, libxkbcommon
+}:
 
 assert stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux";
 
@@ -12,26 +14,53 @@ let
     then "i386"
     else "amd64";
 
-  shortVersion = "1.16.3-stable";
+  shortVersion = "1.17.7-stable";
 
   version = "${shortVersion}_${arch}";
 
   url = "http://desktop-download.mendeley.com/download/apt/pool/main/m/mendeleydesktop/mendeleydesktop_${version}.deb";
   sha256 = if stdenv.system == arch32
-    then "14cxysn1l6s6z8awmqj1glm4146jif0852wiyhjg1dhhh25cvpbv"
-    else "1hdvawj8g4hpj36xy5ys27h1fa76xcdx8apsxa6hpg5xmxvcamqz";
+    then "1frzp5glnxmcad21ilnd5ghs6n1x21w888xi1wbm6dqbfna71p9h"
+    else "0nsfrx3blap3n3q7pn1l69h9v8naqhlmds2vqfxijx54y396xy1x";
 
   deps = [
+    alsaLib
+    dbus
+    expat
+    fontconfig
+    freetype
     gcc.cc
+    glib
+    libcap
+    libxml2
+    libxslt
     orc
-    qt4
+    nspr
+    nss
+    sqlite
     xorg.libX11
+    xorg.libXcomposite
+    xorg.libXcursor
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXi
+    xorg.libXrandr
+    xorg.libXrender
+    xorg.libXtst
+    libxkbcommon
+    xorg.libxcb
+    xorg.libICE
+    xorg.libSM
+
     zlib
+#     qt55.qtbase
+#     qt55.qtdeclarative
+#     qt55.qtsvg
+#     qt55.qtwebkit
   ];
 
-in
-
-stdenv.mkDerivation {
+in stdenv.mkDerivation {
   name = "mendeley-${version}";
 
   src = fetchurl {
@@ -51,7 +80,15 @@ stdenv.mkDerivation {
     patchelf --set-interpreter $interpreter $out/bin/mendeleydesktop
 
     librarypath="${stdenv.lib.makeLibraryPath deps}:$out/lib:$out/lib/qt"
-    wrapProgram $out/bin/mendeleydesktop --prefix LD_LIBRARY_PATH : "$librarypath"
+    wrapProgram $out/bin/mendeleydesktop \
+      --prefix LD_LIBRARY_PATH : "$librarypath" \
+      --set QT_PLUGIN_PATH : "$out/plugins/qt/plugins" \
+      --set QT_QPA_PLATFORM_PLUGIN_PATH "$out/plugins/qt/plugins/platforms" \
+      --set QT_XKB_CONFIG_ROOT= "${libxkbcommon}/share/X11/xkb";
+
+    # Remove vendored libraries
+#     rm -rf $out/lib/qt
+
   '';
 
   dontStrip = true;
