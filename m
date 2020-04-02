From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bluespec: unstable-2020.02.09 -> unstable-2020.04.03
Date: Thu, 02 Apr 2020 23:00:41 +0000
Message-ID: <84142.patch.611809835761@nixpkgs.nixlore.dev>
In-Reply-To: <84142@nixpkgs.nixlore.dev>
References: <84142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84142/commits/611809835761f35cd54c2fcde576962767f35db8
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bumps bluespec to the latest version, which now doesn't use the
bundled tcl anymore (so we use the nixpkgs-provided one).

STP can also be easily stubbed away, by setting STP_STUB=1.
---
 .../compilers/bluespec/default.nix            | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/bluespec/default.nix b/pkgs/development/compilers/bluespec/default.nix
index 49737b48c575..e37e0f3be42a 100644
--- a/pkgs/development/compilers/bluespec/default.nix
+++ b/pkgs/development/compilers/bluespec/default.nix
@@ -11,6 +11,10 @@
 , libpoly
 , perl
 , pkgconfig
+, itktcl
+, incrtcl
+, tcl
+, tk
 , verilog
 , xorg
 , zlib
@@ -23,16 +27,16 @@ let
   # Compiling PreludeBSV fails with more recent GHC versions
   # > imperative statement (not BVI context)
   # https://github.com/B-Lang-org/bsc/issues/20#issuecomment-583724030
-  ghcWithPackages = haskell.packages.ghc844.ghc.withPackages (g: (with g; [old-time regex-compat syb]));
+  ghcWithPackages = haskell.packages.ghc844.ghc.withPackages (g: (with g; [old-time regex-compat syb split]));
 in stdenv.mkDerivation rec {
   pname = "bluespec";
-  version = "unstable-2020.02.09";
+  version = "unstable-2020.04.03";
 
   src = fetchFromGitHub {
     owner  = "B-Lang-org";
     repo   = "bsc";
-    rev    = "05c8afb08078e437c635b9c708124b428ac51b3d";
-    sha256 = "06yhpkz7wga1a0p9031cfjqbzw7205bj2jxgdghhfzmllaiphniy";
+    rev    = "4c4509894388cd7a17fbd4fffab2f35572673539";
+    sha256 = "1m51hagbvqv5kglhik1123rkv3fj57ybqispx8i7xm73rmcayinv";
     fetchSubmodules = true;
   };
 
@@ -41,6 +45,7 @@ in stdenv.mkDerivation rec {
   buildInputs = [
     zlib
     gmpStatic gperf libpoly # yices
+    tcl tk
     libX11 # tcltk
     xorg.libXft
     fontconfig
@@ -57,13 +62,7 @@ in stdenv.mkDerivation rec {
     verilog
   ];
 
-  patches = [
-    # drop stp support https://github.com/B-Lang-org/bsc/pull/31
-    (fetchpatch {
-      url = "https://github.com/flokli/bsc/commit/0bd48ecc2561541dc1368918863c0b2f4915006f.patch";
-      sha256 = "0bam9anld33zfi9d4gs502g94w49zhl5iqmbs2d1p5i19aqpy38l";
-    })
-  ];
+  NIX_LDFLAGS="-L${incrtcl}/lib -L${itktcl}/lib";
 
   preBuild = ''
     patchShebangs \
@@ -80,6 +79,7 @@ in stdenv.mkDerivation rec {
   makeFlags = [
     "NOGIT=1" # https://github.com/B-Lang-org/bsc/issues/12
     "LDCONFIG=ldconfig" # https://github.com/B-Lang-org/bsc/pull/43
+    "STP_STUB=1"
   ];
 
   installPhase = "mv inst $out";
