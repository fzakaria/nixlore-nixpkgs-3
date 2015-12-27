From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darktable: add version 2.0.0
Date: Sun, 27 Dec 2015 20:40:34 +0000
Message-ID: <11982.patch.88d7b65a38f8@nixpkgs.nixlore.dev>
In-Reply-To: <11982@nixpkgs.nixlore.dev>
References: <11982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11982/commits/88d7b65a38f824393da511fb769c9f49558621c5
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also make it optional, as once darktable is updated, there's problems going back to version 1.6

see: `http://www.darktable.org/2015/12/darktable-2-0-released/`
```when updating from the currently stable 1.6.x series, please bear in mind that your edits will be preserved during this process, but it will not be possible to downgrade from 2.0 to 1.6.x any more.```
---
 pkgs/applications/graphics/darktable/default.nix | 14 ++++++++------
 pkgs/development/libraries/pugixml/default.nix   |  4 +++-
 pkgs/top-level/all-packages.nix                  |  1 +
 3 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/graphics/darktable/default.nix b/pkgs/applications/graphics/darktable/default.nix
index 77bddc89e2fc..38d1b84b7d25 100644
--- a/pkgs/applications/graphics/darktable/default.nix
+++ b/pkgs/applications/graphics/darktable/default.nix
@@ -4,26 +4,28 @@
 , lensfun, libXau, libXdmcp, libexif, libglade, libgphoto2, libjpeg
 , libpng, libpthreadstubs, libraw1394, librsvg, libtiff, libxcb
 , openexr, pixman, pkgconfig, sqlite, bash, libxslt, openjpeg
-, mesa }:
+, mesa, majorVersion ? 1, gtk3, lua5_2, pugixml }:
 
 assert stdenv ? glibc;
 
 stdenv.mkDerivation rec {
-  version = "1.6.9";
+  version = if majorVersion == 1 then "1.6.9" else "2.0.0";
   name = "darktable-${version}";
 
   src = fetchurl {
     url = "https://github.com/darktable-org/darktable/releases/download/release-${version}/darktable-${version}.tar.xz";
-    sha256 = "0wri89ygjpv7npiz58mnydhgldywp6arqp9jq3v0g54a56fiwwhg";
+    sha256 = if majorVersion == 1 then "0wri89ygjpv7npiz58mnydhgldywp6arqp9jq3v0g54a56fiwwhg" else "1cbwvzqn3158cy7r499rdwipx7fpb30lrrvh6jy5a4xvpcjzbwnl";
   };
 
   buildInputs =
-    [ GConf atk cairo cmake curl dbus_glib exiv2 glib libgnome_keyring gtk
+    [ GConf atk cairo cmake curl dbus_glib exiv2 glib libgnome_keyring (if  majorVersion == 1 then gtk else gtk3)
       ilmbase intltool lcms lcms2 lensfun libXau libXdmcp libexif
-      libglade libgphoto2 libjpeg libpng libpthreadstubs libraw1394
+      libglade libgphoto2 libjpeg libpng libpthreadstubs
       librsvg libtiff libxcb openexr pixman pkgconfig sqlite libxslt
       libsoup graphicsmagick SDL json_glib openjpeg mesa
-    ];
+    ]
+++ stdenv.lib.optional (majorVersion == 1) libraw1394
+++ stdenv.lib.optional (majorVersion == 2) [ lua5_2 (pugixml.override {pic = true;}) ];
 
   preConfigure = ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${gtk}/include/gtk-2.0"
diff --git a/pkgs/development/libraries/pugixml/default.nix b/pkgs/development/libraries/pugixml/default.nix
index b866a347d95e..748bcc97e356 100644
--- a/pkgs/development/libraries/pugixml/default.nix
+++ b/pkgs/development/libraries/pugixml/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, cmake }:
+{ stdenv, fetchurl, cmake, pic ? false }:
 
 stdenv.mkDerivation rec {
   name = "pugixml-${version}";
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
     sed -ire '/PUGIXML_HAS_LONG_LONG/ s/^\/\///' ../src/pugiconfig.hpp
   '';
 
+  NIX_CFLAGS_COMPILE = stdenv.lib.optional pic "-fpic";
+
   meta = with stdenv.lib; {
     description = "Light-weight, simple and fast XML parser for C++ with XPath support";
     homepage = http://pugixml.org/;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25e65c43119e..5818cc602467 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11363,6 +11363,7 @@ let
   darktable = callPackage ../applications/graphics/darktable {
     inherit (gnome) GConf libglade;
   };
+  darktable2 = darktable.override {majorVersion = 2;};
 
   das_watchdog = callPackage ../tools/system/das_watchdog { };
 
