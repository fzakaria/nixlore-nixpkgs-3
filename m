From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/43] directvnc: reimplement using mkDerivation
Date: Tue, 24 Nov 2015 14:07:06 +0000
Message-ID: <11248.patch.b3144ea2873c@nixpkgs.nixlore.dev>
In-Reply-To: <11248@nixpkgs.nixlore.dev>
References: <11248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11248/commits/b3144ea2873cc1487a3d5e0d633df38474adcb2c
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/directvnc/default.nix | 33 +++++++++-----------
 pkgs/top-level/all-packages.nix              |  4 ++-
 2 files changed, 17 insertions(+), 20 deletions(-)

diff --git a/pkgs/os-specific/linux/directvnc/default.nix b/pkgs/os-specific/linux/directvnc/default.nix
index b6f221b8ea4c..4c47104c5b67 100644
--- a/pkgs/os-specific/linux/directvnc/default.nix
+++ b/pkgs/os-specific/linux/directvnc/default.nix
@@ -1,26 +1,21 @@
-a @ { libjpeg, pkgconfig, zlib, directfb, xproto, ... } :
-let
-  s = import ./src-for-default.nix;
-  buildInputs = with a; [
-    directfb zlib libjpeg pkgconfig xproto
-  ];
-in
-rec {
-  src = a.fetchUrlFromSrcInfo s;
+{ stdenv, fetchurl, pkgconfig, directfb, zlib, libjpeg, xproto }:
 
-  inherit (s) name;
-  inherit buildInputs;
-  configureFlags = [];
+stdenv.mkDerivation rec {
+  name="directvnc-${version}";
+  version="0.7.5-test-051207";
 
-  /* doConfigure should be removed if not needed */
-  phaseNames = ["doConfigure" "doMakeInstall"];
+  src = fetchurl {
+    url = "http://directvnc-rev.googlecode.com/files/directvnc-${version}.tar.gz";
+    sha256 = "1is9hca8an1b1n8436wkv7s08ml5lb95f7h9vznx9br597f106w9";
+  };
 
+  buildInputs = [
+    pkgconfig directfb zlib libjpeg xproto
+  ];
+      
   meta = {
     description = "DirectFB VNC client";
-    maintainers = [
-      a.lib.maintainers.raskin
-    ];
-    platforms = with a.lib.platforms;
-      linux;
+    maintainers = [ stdenv.lib.maintainers.raskin ];
+    platforms = with stdenv.lib.platforms; linux;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 337959e3141c..9dedd8c3bd5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9742,7 +9742,9 @@ let
 
   dietlibc = callPackage ../os-specific/linux/dietlibc { };
 
-  directvnc = builderDefsPackage (callPackage ../os-specific/linux/directvnc) {};
+  directvnc = callPackage ../os-specific/linux/directvnc {
+    inherit (xlibs) xproto;
+  };
 
   dmraid = callPackage ../os-specific/linux/dmraid {
     devicemapper = devicemapper.override {enable_dmeventd = true;};
