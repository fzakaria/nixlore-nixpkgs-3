From: "Pavel Chuprikov" <pschuprikov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] blast: do not build extra deps, +darwin, +dll
Date: Mon, 13 May 2019 05:52:28 +0000
Message-ID: <61430.patch.490c0345cfc3@nixpkgs.nixlore.dev>
In-Reply-To: <61430@nixpkgs.nixlore.dev>
References: <61430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61430/commits/490c0345cfc3421bed24e97a7983970c38bbc24f
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/blast/default.nix         | 20 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  4 +++-
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/science/biology/blast/default.nix b/pkgs/applications/science/biology/blast/default.nix
index 6260245731b4..a0e01f3b0fe8 100644
--- a/pkgs/applications/science/biology/blast/default.nix
+++ b/pkgs/applications/science/biology/blast/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, zlib, bzip2, perl, cpio, gawk, coreutils }:
+{ lib, stdenv, fetchurl, zlib, bzip2, perl, cpio, gawk, coreutils, ApplicationServices }:
 
 stdenv.mkDerivation rec {
   pname = "blast";
@@ -11,7 +11,16 @@ stdenv.mkDerivation rec {
 
   sourceRoot = "ncbi-blast-${version}+-src/c++";
   
-  configureFlags = [ "--without-makefile-auto-update" ];
+  configureFlags = [ 
+    # With flat Makefile we can use all_projects in order not to build extra.
+    # These extra cause clang to hang on Darwin.
+    "--with-flat-makefile"
+    "--without-makefile-auto-update" 
+    "--with-dll"  # build dynamic libraries (static are default)
+    ];
+  
+  makeFlags = [ "all_projects=app/" ];
+
   preConfigure = ''
     export NCBICXX_RECONF_POLICY=warn
     export PWD=$(pwd)
@@ -68,16 +77,13 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ perl ];
 
-  buildInputs = [ coreutils gawk zlib bzip2 cpio ];
+  buildInputs = [ coreutils gawk zlib bzip2 cpio ]
+    ++ lib.optionals stdenv.isDarwin [ ApplicationServices ];
   hardeningDisable = [ "format" ];
 
   patches = [ ./no_slash_bin.patch ];
 
   postInstall = ''
-    # BLAST installs some unit test binaries, but several of them cannot be run
-    # without the corresponding test databases, so clean up
-    rm -f $out/bin/*_unit_test
-
     patchShebangs $out/bin/get_species_taxids.sh
     patchShebangs $out/bin/legacy_blast.pl
     patchShebangs $out/bin/update_blastdb.pl
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4dcec9ba31c3..13b2ccc5c999 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23652,7 +23652,9 @@ in
 
   bftools = callPackage ../applications/science/biology/bftools { };
 
-  blast = callPackage ../applications/science/biology/blast { };
+  blast = callPackage ../applications/science/biology/blast { 
+    inherit (darwin.apple_sdk.frameworks) ApplicationServices; 
+  };
 
   cd-hit = callPackage ../applications/science/biology/cd-hit { };
 
