From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wine: add mpg123
Date: Tue, 07 Apr 2015 10:32:30 +0000
Message-ID: <7234.patch.30b2b0149e9b@nixpkgs.nixlore.dev>
In-Reply-To: <7234@nixpkgs.nixlore.dev>
References: <7234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7234/commits/30b2b0149e9b76b6e93007c17baea8f4e39dff63
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/wine/stable.nix   | 4 ++--
 pkgs/misc/emulators/wine/unstable.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/emulators/wine/stable.nix b/pkgs/misc/emulators/wine/stable.nix
index d2b4817691c3..21eff6d190b3 100644
--- a/pkgs/misc/emulators/wine/stable.nix
+++ b/pkgs/misc/emulators/wine/stable.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, pkgconfig, xlibs, flex, bison, mesa, mesa_noglu, alsaLib
 , ncurses, libpng, libjpeg, lcms2, freetype, fontconfig, gettext, fontforge
-, libxml2, libxslt, openssl, gnutls, cups, libdrm, makeWrapper
+, libxml2, libxslt, openssl, gnutls, cups, libdrm, mpg123, makeWrapper
 }:
 
 assert stdenv.isLinux;
@@ -39,7 +39,7 @@ in stdenv.mkDerivation rec {
     xlibs.libXcursor xlibs.libXinerama xlibs.libXrandr
     xlibs.libXrender xlibs.libXxf86vm xlibs.libXcomposite
     alsaLib ncurses libpng libjpeg lcms2 gettext fontforge
-    libxml2 libxslt openssl gnutls cups makeWrapper
+    libxml2 libxslt openssl gnutls cups mpg123 makeWrapper
   ];
 
   # Wine locates a lot of libraries dynamically through dlopen().  Add
diff --git a/pkgs/misc/emulators/wine/unstable.nix b/pkgs/misc/emulators/wine/unstable.nix
index 14c88ddd3c91..56da3bd9b4f6 100644
--- a/pkgs/misc/emulators/wine/unstable.nix
+++ b/pkgs/misc/emulators/wine/unstable.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, pkgconfig, xlibs, flex, bison, mesa, mesa_noglu, alsaLib
 , ncurses, libpng, libjpeg, lcms, freetype, fontconfig, gettext, fontforge
-, libxml2, libxslt, openssl, gnutls, cups, libdrm, makeWrapper
+, libxml2, libxslt, openssl, gnutls, cups, libdrm, mpg123, makeWrapper
 }:
 
 assert stdenv.isLinux;
@@ -39,7 +39,7 @@ in stdenv.mkDerivation rec {
     xlibs.libXcursor xlibs.libXinerama xlibs.libXrandr
     xlibs.libXrender xlibs.libXxf86vm xlibs.libXcomposite
     alsaLib ncurses libpng libjpeg lcms gettext fontforge
-    libxml2 libxslt openssl gnutls cups makeWrapper
+    libxml2 libxslt openssl gnutls cups mpg123 makeWrapper
   ];
 
   # Wine locates a lot of libraries dynamically through dlopen().  Add
