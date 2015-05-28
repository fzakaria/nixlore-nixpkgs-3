From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] yodl: Sourceforge -> (fetchFrom)GitHub
Date: Thu, 28 May 2015 18:02:33 +0000
Message-ID: <8043.patch.4f49c6467532@nixpkgs.nixlore.dev>
In-Reply-To: <8043@nixpkgs.nixlore.dev>
References: <8043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8043/commits/4f49c64675328e737175a3775c9084af730fe7da
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cosmetic tweaks; maintain.

CC@ pSub

(cherry picked from commit cfe12c7edded9a2b7ac5565469291512aeb19e65)
---
 pkgs/development/tools/misc/yodl/default.nix | 24 ++++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/misc/yodl/default.nix b/pkgs/development/tools/misc/yodl/default.nix
index e58627857171..529e18417c79 100644
--- a/pkgs/development/tools/misc/yodl/default.nix
+++ b/pkgs/development/tools/misc/yodl/default.nix
@@ -1,20 +1,24 @@
-{ stdenv, fetchurl, perl, icmake, utillinux }:
+{ stdenv, fetchFromGitHub, perl, icmake, utillinux }:
 
-stdenv.mkDerivation rec {
+let version = "3.05.01"; in
+stdenv.mkDerivation {
   name = "yodl-${version}";
-  version = "3.05.01";
 
   buildInputs = [ perl icmake ];
 
-  src = fetchurl {
-    url = "mirror://sourceforge/yodl/yodl_${version}.orig.tar.gz";
-    sha256 = "0ghdzr3lzgfzvfymnjbj4mw8vpq098swvipxghhqgfmv58dhwgas";
+  src = fetchFromGitHub {
+    sha256 = "02vbayvnz5p0055456i8kc8qxywkhn7agfrx1kwxaalbsnrd4g9h";
+    rev = version;
+    repo = "yodl";
+    owner = "fbb-git";
   };
 
+  sourceRoot = "yodl-${version}-src/yodl";
+
   preConfigure = ''
-    patchShebangs scripts/.
-    substituteInPlace INSTALL.im --replace /usr $out
     patchShebangs ./build
+    patchShebangs scripts/
+    substituteInPlace INSTALL.im --replace /usr $out
     substituteInPlace macros/rawmacros/startdoc.pl --replace /usr/bin/perl ${perl}/bin/perl
     substituteInPlace scripts/yodl2whatever.in --replace getopt ${utillinux}/bin/getopt
   '';
@@ -33,9 +37,9 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "A package that implements a pre-document language and tools to process it";
-    homepage = http://yodl.sourceforge.net/;
+    homepage = https://fbb-git.github.io/yodl/;
     license = licenses.gpl3;
-    maintainers = with maintainers; [ pSub ];
+    maintainers = with maintainers; [ nckx pSub ];
     platforms = platforms.linux;
   };
 }
