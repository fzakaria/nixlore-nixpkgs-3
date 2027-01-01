From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: 343 -> 344
Date: Fri, 01 Jan 2027 22:46:43 +0000
Message-ID: <610339.patch.48029638766d@nixpkgs.nixlore.dev>
In-Reply-To: <610339@nixpkgs.nixlore.dev>
References: <610339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610339/commits/48029638766d0f58681b001982f53f8ce9c11e13
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://diffoscope.org/news/diffoscope-344-released/
---
 pkgs/by-name/di/diffoscope/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 91548069110e..98515cb7bcf3 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -9,6 +9,7 @@
   apktool,
   asar,
   binutils-unwrapped-all-targets,
+  binwalk,
   bzip2,
   cbfstool,
   cdrkit,
@@ -112,12 +113,12 @@ in
 # Note: when upgrading this package, please run the list-missing-tools.sh script as described below!
 python.pkgs.buildPythonApplication rec {
   pname = "diffoscope";
-  version = "343";
+  version = "344";
   pyproject = true;
 
   src = fetchurl {
     url = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
-    hash = "sha256-j3SVhKVBQzIPdMEJx2LyIQnJa0rAR1IGggjzT2RG+8w=";
+    hash = "sha256-gnb+s9C/UXwYs0fSRm71PofqeqWRyhpvMpW4wwppdh0=";
   };
 
   outputs = [
@@ -161,6 +162,7 @@ python.pkgs.buildPythonApplication rec {
     [
       acl
       binutils-unwrapped-all-targets
+      binwalk
       bzip2
       cdrkit
       colordiff
