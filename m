From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "Fixing tarball build (failure evaluating glibcInfo in powerpc-linux)"
Date: Mon, 11 Mar 2013 18:50:24 +0000
Message-ID: <372.patch.3b42da823b9a@nixpkgs.nixlore.dev>
In-Reply-To: <372@nixpkgs.nixlore.dev>
References: <372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372/commits/3b42da823b9a1d4a843ea18615f8d33c00dc8259
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c94595f13b24dcde98688134cb29d4b0b06602ff.

This was fixed by shlevy in 1c861818578cf221c4b9ccb35164871b00d9b235, and I
didn't notice it.
---
 pkgs/development/libraries/glibc/2.17/common.nix | 1 -
 pkgs/top-level/python-packages.nix               | 5 +++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.17/common.nix b/pkgs/development/libraries/glibc/2.17/common.nix
index 45d2c6f38e63..3006ff490136 100644
--- a/pkgs/development/libraries/glibc/2.17/common.nix
+++ b/pkgs/development/libraries/glibc/2.17/common.nix
@@ -16,7 +16,6 @@ let
 
 in
 
-assert stdenv.gcc != null;
 assert cross != null -> gccCross != null;
 assert mig != null -> machHeaders != null;
 assert machHeaders != null -> hurdHeaders != null;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 631f5c907ede..9d8e7d814bf0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -789,11 +789,11 @@ pythonPackages = python.modules // rec {
   };
 
   deluge = buildPythonPackage rec {
-    name = "deluge-1.3.5";
+    name = "deluge-1.3.6";
 
     src = fetchurl {
       url = "http://download.deluge-torrent.org/source/${name}.tar.gz";
-      md5 = "fbf52593a85bfa7c8520834fa9177fba";
+      md5 = "33557678bf2f320de670ddaefaea009d";
     };
 
     # TODO: gui, procsettitle
@@ -824,6 +824,7 @@ pythonPackages = python.modules // rec {
       description = "Contains implementations of freedesktop.org standards";
       license = "LGPLv2";
       maintainers = [ stdenv.lib.maintainers.iElectric ];
+      platforms = stdenv.lib.platforms.all;
     };
   };
 
