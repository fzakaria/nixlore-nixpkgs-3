From: "Jeffrey David Johnson" <jefdaj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] work on fixing up bioconductor packages
Date: Wed, 23 Mar 2016 06:12:00 +0000
Message-ID: <14144.patch.c9934bbcb8de@nixpkgs.nixlore.dev>
In-Reply-To: <14144@nixpkgs.nixlore.dev>
References: <14144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14144/commits/c9934bbcb8de5143fa1bd72d05558a822178a833
X-GitHub-Login: jefdaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index fbed3cff8463..931692709f78 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -698,6 +698,12 @@ let
 
   # Packages which cannot be installed due to lack of dependencies or other reasons.
   brokenPackages = [
+    "vmsbase" # broken build
+    "vcfR" # broken build
+    "strataG" # broken build
+    "SSDM" # broken build
+    "SimInf" # broken build
+    "shazam" # broken build
     "rsvg" # broken build
     "Rothermel" # broken build
     "rfPermute" # broken build
@@ -719,10 +725,6 @@ let
     "x13binary" # broken build
     "fds" # broken build
     "exifr" # broken build
-    "TTAinterfaceTrendAnalysis" # depends on broken package euroMix
-    "stylo" # depends on broken package euroMix
-    "stosim" # depends on broken package euroMix
-    "SRRS" # depends on broken package euroMix
     "rite" # depends on broken package euroMix
     "MBCB" # depends on broken package euroMix
     "forensim" # depends on broken package euroMix
@@ -1687,8 +1689,6 @@ let
     "Surrogate" # depends on broken package nlopt
     "svglite" # depends on broken package gdtools
     "sybilSBML" # build is broken
-    "synchronicity" # build is broken
-    "synthpop" # build is broken
     "systemfit" # depends on broken package nlopt
     "TcGSA" # depends on broken package nlopt
     "TDMR" # depends on broken package nlopt
