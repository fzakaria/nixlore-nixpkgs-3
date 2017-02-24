From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/69] smartmontools: update drivedb.h to latest SVN version 4391
Date: Fri, 24 Feb 2017 14:14:19 +0000
Message-ID: <23149.patch.b57162e17e11@nixpkgs.nixlore.dev>
In-Reply-To: <23149@nixpkgs.nixlore.dev>
References: <23149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23149/commits/b57162e17e11f11ae7a55fac03a0cb00a9b7766c
X-GitHub-Login: mogria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/smartmontools/default.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
index 1a9e2d3b5b9b..c3f05edd9adb 100644
--- a/pkgs/tools/system/smartmontools/default.nix
+++ b/pkgs/tools/system/smartmontools/default.nix
@@ -1,8 +1,20 @@
-{ stdenv, fetchurl,
-IOKit ? null , ApplicationServices ? null }:
+{ stdenv, fetchurl, IOKit ? null , ApplicationServices ? null }:
+
+let
 
-stdenv.mkDerivation rec {
   version = "6.5";
+
+  dbrev = "4391";
+  drivedbBranch = "RELEASE_${builtins.replaceStrings ["."] ["_"] version}_DRIVEDB";
+  driverdb = fetchurl {
+    url = "http://sourceforge.net/p/smartmontools/code/${dbrev}/tree/branches/${drivedbBranch}/smartmontools/drivedb.h?format=raw";
+    sha256 = "1da99m81wr0rjdhcz2xx0sbbrqxkxffja2kllg4srmhih7fps5p1";
+    name = "smartmontools-drivedb.h";
+  };
+
+in
+
+stdenv.mkDerivation rec {
   name = "smartmontools-${version}";
 
   src = fetchurl {
@@ -13,6 +25,7 @@ stdenv.mkDerivation rec {
   buildInputs = [] ++ stdenv.lib.optionals stdenv.isDarwin [IOKit ApplicationServices];
 
   patches = [ ./smartmontools.patch ];
+  postPatch = "cp -v ${driverdb} drivedb.h";
 
   meta = with stdenv.lib; {
     description = "Tools for monitoring the health of hard drives";
