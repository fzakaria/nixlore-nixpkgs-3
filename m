From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] suitesparse: do not build Mongoose & GraphBLAS
Date: Tue, 10 Mar 2020 19:38:21 +0000
Message-ID: <82274.patch.c16d5b653432@nixpkgs.nixlore.dev>
In-Reply-To: <82274@nixpkgs.nixlore.dev>
References: <82274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82274/commits/c16d5b6534321ee0495e1e42fcc1b7e0baa06b62
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have package for them
---
 .../libraries/science/math/suitesparse/default.nix         | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
index 5786ae49ee57..4eb3264b2af2 100644
--- a/pkgs/development/libraries/science/math/suitesparse/default.nix
+++ b/pkgs/development/libraries/science/math/suitesparse/default.nix
@@ -3,7 +3,6 @@
 , gfortran
 , openblas
 , metis
-, cmake
 , fixDarwinDylibNames
 , gnum4
 , enableCuda ? false
@@ -24,7 +23,6 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    cmake
     gnum4
   ] ++ stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
 
@@ -34,13 +32,14 @@ stdenv.mkDerivation rec {
     gfortran.cc.lib
   ] ++ stdenv.lib.optional enableCuda cudatoolkit;
 
-  dontUseCmakeConfigure = true;
-
   preConfigure = ''
     mkdir -p $out/lib
     mkdir -p $dev/include
     mkdir -p $doc/share/doc/${pname}-${version}
 
+    # Mongoose and GraphBLAS are packaged separately
+    sed -i "Makefile" -e '/GraphBLAS\|Mongoose/d'
+
     sed -i "SuiteSparse_config/SuiteSparse_config.mk" \
         -e '/CHOLMOD_CONFIG ?=/ s/$/ -DNPARTITION/'
   ''
