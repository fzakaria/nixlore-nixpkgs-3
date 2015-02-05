From: "Jim Garrison" <jim@garrison.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkscape: 0.48.5 -> 0.91
Date: Thu, 05 Feb 2015 06:08:32 +0000
Message-ID: <6167.patch.05265751b259@nixpkgs.nixlore.dev>
In-Reply-To: <6167@nixpkgs.nixlore.dev>
References: <6167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6167/commits/05265751b259e1410dfbd6c306a1b5ede1c1b835
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/inkscape/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 38ceefa45230..b55b0272d7dd 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -1,18 +1,16 @@
 { stdenv, fetchurl, pkgconfig, perl, perlXMLParser, gtk, libXft
 , libpng, zlib, popt, boehmgc, libxml2, libxslt, glib, gtkmm
 , glibmm, libsigcxx, lcms, boost, gettext, makeWrapper, intltool
-, gsl, python, pyxml, lxml, poppler, imagemagick, libwpg }:
+, gsl, python, pyxml, lxml, poppler, imagemagick, libwpg, librevenge }:
 
 stdenv.mkDerivation rec {
-  name = "inkscape-0.48.5";
+  name = "inkscape-0.91";
 
   src = fetchurl {
-    url = "mirror://sourceforge/inkscape/${name}.tar.bz2";
-    sha256 = "0sfr7a1vr1066rrkkqbqvcqs3gawalj68ralnhd6k87jz62fcv1b";
+    url = "https://inkscape.org/media/resources/file/${name}.tar.bz2";
+    sha256 = "06ql3x732x2rlnanv0a8aharsnj91j5kplksg574090rks51z42d";
   };
 
-  patches = [ ./configure-python-libs.patch ];
-
   postPatch = stdenv.lib.optionalString doCheck
     ''sed -i 's:#include "../../src:#include "src:' src/cxxtests.cpp'';
 
@@ -25,11 +23,9 @@ stdenv.mkDerivation rec {
   buildInputs = [
     pkgconfig perl perlXMLParser gtk libXft libpng zlib popt boehmgc
     libxml2 libxslt glib gtkmm glibmm libsigcxx lcms boost gettext
-    makeWrapper intltool gsl poppler imagemagick libwpg
+    makeWrapper intltool gsl poppler imagemagick libwpg librevenge
   ];
 
-  configureFlags = "--with-python";
-
   enableParallelBuilding = true;
   doCheck = true;
   checkFlags = "-j1";
