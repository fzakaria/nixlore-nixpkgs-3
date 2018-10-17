From: "Andy Chun @noneucat" <andy@lolc.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Updated license & further cleanup
Date: Wed, 17 Oct 2018 08:00:36 +0000
Message-ID: <48610.patch.a7fb0744af63@nixpkgs.nixlore.dev>
In-Reply-To: <48610@nixpkgs.nixlore.dev>
References: <48610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48610/commits/a7fb0744af63ae9890083c2df62b0acdae7452b7
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/polar-bookshelf/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/polar-bookshelf/default.nix b/pkgs/applications/misc/polar-bookshelf/default.nix
index d4003c83c841..1a46b275a5e3 100644
--- a/pkgs/applications/misc/polar-bookshelf/default.nix
+++ b/pkgs/applications/misc/polar-bookshelf/default.nix
@@ -5,7 +5,7 @@
 , libXcursor, libXdamage, libXrandr, libXcomposite
 , libXext, libXfixes, libXrender, libXtst, libXScrnSaver
 , nss, nspr, alsaLib, cups, fontconfig, expat
-, libudev0-shim, glibc, curl, openssl, nghttp2, gnome3 }:
+, libudev0-shim, glibc, curl, openssl, libnghttp2, gnome3 }:
 
 
 stdenv.mkDerivation rec {
@@ -26,7 +26,6 @@ stdenv.mkDerivation rec {
     gnome2.pango
     atk
     gdk_pixbuf
-    glib
     at-spi2-atk
     dbus
     libX11
@@ -56,7 +55,7 @@ stdenv.mkDerivation rec {
     dpkg
   ];
 
-  runtimeLibs = lib.makeLibraryPath [ libudev0-shim glibc curl openssl nghttp2 ];
+  runtimeLibs = lib.makeLibraryPath [ libudev0-shim glibc curl openssl libnghttp2 ];
 
   unpackPhase = "dpkg-deb -x $src .";
 
@@ -79,8 +78,8 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = https://getpolarized.io/;
-    description = "Personal knowledge repository for PDF and web content supporting incremental reading and document annotation.";
-    license = stdenv.lib.licenses.gpl2Plus;
+    description = "Personal knowledge repository for PDF and web content supporting incremental reading and document annotation";
+    license = stdenv.lib.licenses.gpl3;
     platforms = stdenv.lib.platforms.linux;
     maintainers = [ stdenv.lib.maintainers.noneucat ];
   };
