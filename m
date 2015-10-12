From: "Michel Kuhlmann" <michel@kuhlmanns.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: fix some modules with configure-shebang-error
Date: Mon, 12 Oct 2015 08:12:04 +0000
Message-ID: <10343.patch.ec8f31d26cb3@nixpkgs.nixlore.dev>
In-Reply-To: <10343@nixpkgs.nixlore.dev>
References: <10343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10343/commits/ec8f31d26cb3cedf8ab76765153c3c771e645806
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- xml2: fix configure script
- rversion, devtools: mark as unbroken
  dependency R-curl was fixed in 513e31185bb15a8c2b52149b1f1c2b3fe1740745
---
 pkgs/development/r-modules/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 68ed405ad7c2..0b0bf4871ac7 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -999,7 +999,6 @@ let
     "DESeq" # broken build
     "DESP" # broken build
     "destiny" # depends on broken package VIM-4.3.0
-    "devtools" # broken build
     "DEXSeq" # depends on broken package Rsamtools-1.21.8
     "dexus" # broken build
     "DFP" # broken build
@@ -1573,7 +1572,6 @@ let
     "npIntFactRep" # depends on broken package nlopt-2.4.2
     "NSM3" # broken build
     "nucleR" # depends on broken package Rsamtools-1.21.8
-    "oai" # depends on broken package r-xml2-0.1.2
     "OCplus" # broken build
     "OGSA" # broken build
     "oligoClasses" # depends on broken package affyio-1.37.0
@@ -1934,7 +1932,6 @@ let
     "RUVnormalize" # Build Is Broken
     "RUVSeq" # depends on broken package Rsamtools-1.21.8
     "RVAideMemoire" # depends on broken package nlopt-2.4.2
-    "rversions" # broken build
     "rvest" # broken build
     "RVFam" # depends on broken package nlopt-2.4.2
     "RVideoPoker" # depends on broken package rpanel-1.1-3
@@ -2153,7 +2150,6 @@ let
     "XDE" # broken build
     "x_ent" # broken build
     "xergm" # depends on broken package nlopt-2.4.2
-    "xml2" # broken build
     "xps" # build is broken
     "XVector" # broken build
     "yaqcaffy" # depends on broken package affyio-1.37.0
@@ -2177,7 +2173,10 @@ let
     });
 
     xml2 = old.xml2.overrideDerivation (attrs: {
-      preConfigure = "export LIBXML_INCDIR=${pkgs.libxml2}/include/libxml2";
+      preConfigure = ''
+        export LIBXML_INCDIR=${pkgs.libxml2}/include/libxml2
+        patchShebangs configure
+        '';
     });
 
     curl = old.curl.overrideDerivation (attrs: {
