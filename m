From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netpbm: 10.70.0 -> 10.73.07
Date: Sat, 18 Feb 2017 05:39:35 +0000
Message-ID: <22931.patch.24029fd907b1@nixpkgs.nixlore.dev>
In-Reply-To: <22931@nixpkgs.nixlore.dev>
References: <22931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22931/commits/24029fd907b18128a73d00f8c2c4e16a8b69617a
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/netpbm/default.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/graphics/netpbm/default.nix b/pkgs/tools/graphics/netpbm/default.nix
index 3c724ccc2b83..fe8ed52fecec 100644
--- a/pkgs/tools/graphics/netpbm/default.nix
+++ b/pkgs/tools/graphics/netpbm/default.nix
@@ -1,13 +1,18 @@
-{ lib, stdenv, fetchurl, pkgconfig, libjpeg, libpng, flex, zlib, perl, libxml2
+{ lib, stdenv, fetchsvn, pkgconfig, libjpeg, libpng, flex, zlib, perl, libxml2
 , makeWrapper, libtiff
 , enableX11 ? false, libX11 }:
 
-stdenv.mkDerivation rec {
-  name = "netpbm-10.70.00";
+let
+  version = "10.73.07";
+  rev = 2885;
 
-  src = fetchurl {
-    url = "mirror://gentoo/distfiles/${name}.tar.xz";
-    sha256 = "14vxmzbwsy4rzrqjnzr4cvz1s0amacq69faps3v1j1kr05lcns0j";
+in stdenv.mkDerivation rec {
+  name = "netpbm-${version}";
+
+  src = fetchsvn {
+    url    = "http://svn.code.sf.net/p/netpbm/code/stable";
+    inherit rev;
+    sha256 = "004p95769800zh9a2zzm41k8l29c5wnnk6viz9b4fgb2g4gl3sn1";
   };
 
   postPatch = /* CVE-2005-2471, from Arch */ ''
@@ -52,10 +57,10 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = http://netpbm.sourceforge.net/;
     description = "Toolkit for manipulation of graphic images";
     license = "GPL,free";
-    platforms = stdenv.lib.platforms.linux;
+    platforms = with platforms; linux;
   };
 }
