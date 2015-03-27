From: "=" <kovirobi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added version number to fatsort
Date: Fri, 27 Mar 2015 11:53:57 +0000
Message-ID: <7025.patch.080c52c4914d@nixpkgs.nixlore.dev>
In-Reply-To: <7025@nixpkgs.nixlore.dev>
References: <7025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7025/commits/080c52c4914d1ea086002f7027d118d0abfe5308
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Website monitor.nixos.org reported it as out of date when in reality it
just had no version number.
---
 pkgs/tools/filesystems/fatsort/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/fatsort/default.nix b/pkgs/tools/filesystems/fatsort/default.nix
index 3e483a293649..b0f8ee2cff4e 100644
--- a/pkgs/tools/filesystems/fatsort/default.nix
+++ b/pkgs/tools/filesystems/fatsort/default.nix
@@ -1,9 +1,11 @@
 {stdenv, fetchurl, help2man}:
 
-stdenv.mkDerivation {
-  name = "fatsort";
+stdenv.mkDerivation rec {
+  version = "1.3.365";
+  name = "fatsort-${version}";
+
   src = fetchurl {
-    url = mirror://sourceforge/fatsort/fatsort-1.3.365.tar.gz;
+    url = "mirror://sourceforge/fatsort/${name}.tar.gz";
     sha256 = "0g9zn2ns86g7zmy0y8hw1w1zhnd51hy8yl6kflyhxs49n5sc7b3p";
   };
 
@@ -16,5 +18,6 @@ stdenv.mkDerivation {
     description = "Sorts FAT partition table, for devices that don't do sorting of files.";
     maintainers = [ stdenv.lib.maintainers.kovirobi ];
     license = stdenv.lib.licenses.gpl2;
+    version = "${version}";
   };
 }
