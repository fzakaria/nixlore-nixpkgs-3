From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mupdf: update mujs to fix multiple CVEs
Date: Sat, 11 Feb 2017 14:17:13 +0000
Message-ID: <22665.patch.890f40ddebbe@nixpkgs.nixlore.dev>
In-Reply-To: <22665@nixpkgs.nixlore.dev>
References: <22665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22665/commits/890f40ddebbe366a07e6cbdbef441755fa9d2f81
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mupdf/default.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
index e1926ce386f7..2d4617cab634 100644
--- a/pkgs/applications/misc/mupdf/default.nix
+++ b/pkgs/applications/misc/mupdf/default.nix
@@ -1,8 +1,15 @@
-{ stdenv, fetchurl, fetchpatch, pkgconfig
+{ stdenv, fetchgit, fetchurl, fetchpatch, pkgconfig
 , zlib, freetype, libjpeg, jbig2dec, openjpeg
 , libX11, libXcursor, libXrandr, libXinerama, libXext, harfbuzz, mesa }:
 
-stdenv.mkDerivation rec {
+let
+  mujs = fetchgit {
+    url    = "http://git.ghostscript.com/mujs.git";
+    rev    = "4006739a28367c708dea19aeb19b8a1a9326ce08";
+    sha256 = "0wvjl8lkh0ga6fkmxgjqq77yagncbv1bdy6hpnxq31x3mkwn1s51";
+  };
+
+in stdenv.mkDerivation rec {
   version = "1.9a";
   name = "mupdf-${version}";
 
@@ -33,12 +40,12 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "prefix=$(out)" ];
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ zlib libX11 libXcursor libXext harfbuzz mesa libXrandr libXinerama freetype libjpeg jbig2dec openjpeg ];
+  buildInputs = [ mujs zlib libX11 libXcursor libXext harfbuzz mesa libXrandr libXinerama freetype libjpeg jbig2dec openjpeg ];
   outputs = [ "bin" "dev" "out" "doc" ];
 
   preConfigure = ''
-    # Don't remove mujs because upstream version is incompatible
-    rm -rf thirdparty/{curl,freetype,glfw,harfbuzz,jbig2dec,jpeg,openjpeg,zlib}
+    rm -rf thirdparty/{curl,freetype,glfw,harfbuzz,jbig2dec,jpeg,mujs,openjpeg,zlib}
+    cp -r ${mujs} thirdparty/mujs
   '';
 
   postInstall = ''
