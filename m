From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc-7.10.1: cherry-pick Cabal bugfix for GHCJS
Date: Sun, 29 Mar 2015 03:05:03 +0000
Message-ID: <7064.patch.981dbc35d146@nixpkgs.nixlore.dev>
In-Reply-To: <7064@nixpkgs.nixlore.dev>
References: <7064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7064/commits/981dbc35d14676e804462136a7698c6fcfe694fc
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/7.10.1.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/7.10.1.nix b/pkgs/development/compilers/ghc/7.10.1.nix
index 629ac69d36fa..5bec1fa3f559 100644
--- a/pkgs/development/compilers/ghc/7.10.1.nix
+++ b/pkgs/development/compilers/ghc/7.10.1.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, ghc, perl, gmp, ncurses, libiconv }:
+{ stdenv, fetchurl, fetchpatch, ghc, perl, gmp, ncurses, libiconv }:
 
 let
 
@@ -13,6 +13,13 @@ let
     ''}
   '';
 
+  # We patch Cabal for GHCJS. See: https://github.com/haskell/cabal/issues/2454
+  # This should be removed when GHC includes Cabal > 1.22.2.0
+  cabalPatch = fetchpatch {
+    url = https://github.com/haskell/cabal/commit/f11b7c858bb25be78b81413c69648c87c446859e.patch;
+    sha256 = "1z56yyc7lgc78g847qf19f5n1yk054pzlnc2i178dpsj0mgjppyb";
+  };
+
 in
 
 stdenv.mkDerivation rec {
@@ -28,9 +35,13 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  # We patch Cabal for GHCJS. See: https://github.com/haskell/cabal/issues/2454
+  postPatch = ''
+    pushd libraries/Cabal
+    patch -p1 < ${cabalPatch}
+    popd
+  '';
+
   preConfigure = ''
-    sed -i 's/HcPkg.useSingleFileDb = .*/HcPkg.useSingleFileDb = False/' libraries/Cabal/Cabal/Distribution/Simple/GHCJS.hs
     echo >mk/build.mk "${buildMK}"
     sed -i -e 's|-isysroot /Developer/SDKs/MacOSX10.5.sdk||' configure
   '' + stdenv.lib.optionalString (!stdenv.isDarwin) ''
