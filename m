From: "Jeffrey David Johnson" <jefdaj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] work on fixing up bioconductor packages
Date: Wed, 23 Mar 2016 06:12:01 +0000
Message-ID: <14144.patch.3c0fb5ede1bb@nixpkgs.nixlore.dev>
In-Reply-To: <14144@nixpkgs.nixlore.dev>
References: <14144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14144/commits/3c0fb5ede1bb11f20fa607cb8c6833cd1e71dfdb
X-GitHub-Login: jefdaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 931692709f78..d339eaccf750 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -369,9 +369,7 @@ let
     ShortRead = [ pkgs.zlib ];
     oligo = [ pkgs.zlib ];
     gmapR = [ pkgs.zlib ];
-    ncdf = [ pkgs.netcdf ];
     Rsubread = [ pkgs.zlib ];
-    SemiCompRisks = [ pkgs.gsl_1 ];
     XVector = [ pkgs.zlib ];
     Rsamtools = [ pkgs.zlib ];
     rtracklayer = [ pkgs.zlib ];
@@ -698,6 +696,8 @@ let
 
   # Packages which cannot be installed due to lack of dependencies or other reasons.
   brokenPackages = [
+    "spoccutils" # depends on broken package spocc
+    "mapr" # depends on broken package spocc
     "vmsbase" # broken build
     "vcfR" # broken build
     "strataG" # broken build
@@ -1084,14 +1084,12 @@ let
     "rjags" # broken build
     "proteoQC" # depends on broken package rTANDEM
     "PGA" # depends on broken package rTANDEM
-    "cudatoolkit" # broken build
     "MBESS" # depends on broken package OpenMx
     "IONiseR" # depends on broken package rhdf5
     "DOQTL" # depends on broken package rhdf5
     "DmelSGI" # depends on broken package rhdf5
     "flowDiv" # depends on broken package ncdfFlow
     "ChemmineDrugs" # depends on broken package ChemmineR
-    "nlopt" # broken build
     "stpm" # depends on broken package nloptr
     "sjmisc" # depends on broken package nloptr
     "rstanarm" # depends on broken package nloptr
