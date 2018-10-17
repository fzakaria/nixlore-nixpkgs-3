From: "Andy Chun @noneucat" <andy@lolc.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Use autoPatchelfHook
Date: Wed, 17 Oct 2018 08:00:34 +0000
Message-ID: <48610.patch.8d5cd347e7cf@nixpkgs.nixlore.dev>
In-Reply-To: <48610@nixpkgs.nixlore.dev>
References: <48610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48610/commits/8d5cd347e7cf4f196f767c8af1b225b3705d1775
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/polar-bookshelf/default.nix          | 65 ++++++++-----------
 1 file changed, 27 insertions(+), 38 deletions(-)

diff --git a/pkgs/applications/misc/polar-bookshelf/default.nix b/pkgs/applications/misc/polar-bookshelf/default.nix
index 42b0025f9ff7..d119b01eb41f 100644
--- a/pkgs/applications/misc/polar-bookshelf/default.nix
+++ b/pkgs/applications/misc/polar-bookshelf/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, makeWrapper, fetchurl
-, dpkg, wrapGAppsHook
+, dpkg, wrapGAppsHook, autoPatchelfHook
 , gtk3, cairo, gnome2, atk, gdk_pixbuf, glib
 , at-spi2-atk, dbus, libX11, libxcb, libXi
 , libXcursor, libXdamage, libXrandr, libXcomposite
@@ -22,43 +22,40 @@ stdenv.mkDerivation rec {
     gnome3.gsettings_desktop_schemas
     glib
     gtk3
+    cairo
+    gnome2.pango
+    atk
+    gdk_pixbuf
+    glib
+    at-spi2-atk
+    dbus
+    libX11
+    libxcb
+    libXi
+    libXcursor
+    libXdamage
+    libXrandr
+    libXcomposite
+    libXext
+    libXfixes
+    libXrender
+    libXtst
+    libXScrnSaver
+    nss
+    nspr
+    alsaLib
+    cups
+    fontconfig
+    expat
   ];
 
   nativeBuildInputs = [ 
     wrapGAppsHook
+    autoPatchelfHook
     makeWrapper 
     dpkg
   ];
 
-  libPath = lib.makeLibraryPath [
-      gtk3
-      cairo
-      gnome2.pango
-      atk
-      gdk_pixbuf
-      glib
-      at-spi2-atk
-      dbus
-      libX11
-      libxcb
-      libXi
-      libXcursor
-      libXdamage
-      libXrandr
-      libXcomposite
-      libXext
-      libXfixes
-      libXrender
-      libXtst
-      libXScrnSaver
-      nss
-      nspr
-      alsaLib
-      cups
-      fontconfig
-      expat
-  ];
-
   runtimeLibs = lib.makeLibraryPath [ libudev0-shim glibc curl openssl nghttp2 ];
 
   unpackPhase = "dpkg-deb -x $src .";
@@ -77,14 +74,6 @@ stdenv.mkDerivation rec {
   '';
 
   preFixup = ''
-    for lib in $out/lib/*.so; do
-      patchelf --set-rpath "$out/lib:${libPath}" $lib
-    done
-
-    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-             --set-rpath "$out/lib:${libPath}" \
-             $out/bin/polar-bookshelf 
-
     gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "${runtimeLibs}" )
   '';
 
