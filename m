From: "Josef Kemetmueller" <josef.kemetmueller@aon.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgeotiff: 1.2.5 -> 1.4.2
Date: Sat, 05 Nov 2016 16:11:59 +0000
Message-ID: <20190.patch.4647acb350fd@nixpkgs.nixlore.dev>
In-Reply-To: <20190@nixpkgs.nixlore.dev>
References: <20190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20190/commits/4647acb350fd4e6da914728f227784262c0e35b6
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libgeotiff/default.nix            | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/libgeotiff/default.nix b/pkgs/development/libraries/libgeotiff/default.nix
index 01dd6b0d49eb..496306c254d2 100644
--- a/pkgs/development/libraries/libgeotiff/default.nix
+++ b/pkgs/development/libraries/libgeotiff/default.nix
@@ -1,14 +1,19 @@
-{ stdenv, fetchurl, libtiff }:
+{ stdenv, fetchurl, libtiff, libjpeg, proj, zlib}:
 
-stdenv.mkDerivation {
-  name = "libgeotiff-1.2.5";
+stdenv.mkDerivation rec {
+  version = "1.4.2";
+  name = "libgeotiff-${version}";
 
   src = fetchurl {
-    url = http://download.osgeo.org/geotiff/libgeotiff/libgeotiff-1.2.5.tar.gz;
-    sha256 = "0z2yx77pm0zs81hc0b4lwzdd5s0rxcbylnscgq80b649src1fyzj";
+    url = "http://download.osgeo.org/geotiff/libgeotiff/${name}.tar.gz";
+    sha256 = "0vjy3bwfhljjx66p9w999i4mdhsf7vjshx29yc3pn5livf5091xd";
   };
 
-  buildInputs = [ libtiff ];
+  configureFlags = [
+    "--with-jpeg=${libjpeg.dev}"
+    "--with-zlib=${zlib.dev}"
+  ];
+  buildInputs = [ libtiff proj ];
 
   hardeningDisable = [ "format" ];
 
