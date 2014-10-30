From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boost156: remove separate lib directory
Date: Thu, 30 Oct 2014 23:38:24 +0000
Message-ID: <4739.patch.f7068a8ce7a0@nixpkgs.nixlore.dev>
In-Reply-To: <4739@nixpkgs.nixlore.dev>
References: <4739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4739/commits/f7068a8ce7a02bf0bfd155d5d9fcfbf249d07915
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/1.56.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/boost/1.56.nix b/pkgs/development/libraries/boost/1.56.nix
index 212b6ca0dee5..7572ebbffa2a 100644
--- a/pkgs/development/libraries/boost/1.56.nix
+++ b/pkgs/development/libraries/boost/1.56.nix
@@ -47,7 +47,6 @@ let
 
   genericB2Flags = [
     "--prefix=$out"
-    "--libdir=$lib/lib"
     "-j$NIX_BUILD_CORES"
     "--layout=${layout}"
     "variant=${variant}"
@@ -84,10 +83,6 @@ let
     # Let boost install everything else
     ./b2 ${b2Args} install
   '';
-
-  commonConfigureFlags = [
-    "--libdir=$(lib)/lib"
-  ];
 in
 
 stdenv.mkDerivation {
@@ -113,7 +108,7 @@ stdenv.mkDerivation {
     ++ stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
 
   configureScript = "./bootstrap.sh";
-  configureFlags = commonConfigureFlags ++ [
+  configureFlags = [
     "--with-icu=${icu}"
     "--with-python=${python}/bin/python"
   ] ++ optional (toolset != null) "--with-toolset=${toolset}";
@@ -124,8 +119,6 @@ stdenv.mkDerivation {
 
   installPhase = installer nativeB2Args;
 
-  outputs = [ "out" "lib" ];
-
   crossAttrs = rec {
     buildInputs = [ expat.crossDrv zlib.crossDrv bzip2.crossDrv ];
     # all buildInputs set previously fell into propagatedBuildInputs, as usual, so we have to
@@ -134,7 +127,7 @@ stdenv.mkDerivation {
     # We want to substitute the contents of configureFlags, removing thus the
     # usual --build and --host added on cross building.
     preConfigure = ''
-      export configureFlags="--prefix=$out --without-icu ${concatStringsSep " " commonConfigureFlags}"
+      export configureFlags="--prefix=$out --without-icu"
       set -x
       cat << EOF > user-config.jam
       using gcc : cross : $crossConfig-g++ ;
