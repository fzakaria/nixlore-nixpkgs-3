From: "Roger Mason" <rmason@mun.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Add CERN ROOT package
Date: Wed, 15 Jan 2014 19:54:08 +0000
Message-ID: <1532.patch.2470cee84b3f@nixpkgs.nixlore.dev>
In-Reply-To: <1532@nixpkgs.nixlore.dev>
References: <1532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1532/commits/2470cee84b3f0c15ae4aa783d13cbcb1c93e886f
X-GitHub-Login: sprock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/physics/root/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/physics/root/default.nix b/pkgs/applications/science/physics/root/default.nix
index f07f7eae0a7d..40db44e4551e 100644
--- a/pkgs/applications/science/physics/root/default.nix
+++ b/pkgs/applications/science/physics/root/default.nix
@@ -1,10 +1,11 @@
 { stdenv, fetchurl, cmake, mesa, libX11, gfortran, libXpm, libXft, libXext, zlib }:
 
 stdenv.mkDerivation rec {
-  name = "root_v5.34.14";
+  version = "5.34.14";
+  name = "root-${version}";
 
   src = fetchurl {
-    url = "ftp://root.cern.ch/root/${name}.source.tar.gz";
+    url = "ftp://root.cern.ch/root/root_v${version}.source.tar.gz";
     sha256 = "d5347ba1b614eb083cf08050b784d66a93c125ed89938708da1adb33323dee2b";
   };
 
@@ -17,8 +18,8 @@ stdenv.mkDerivation rec {
   patchFlags = "-p0";
 
   meta = {
-    description = "A data analysis framework";
-    #maintainers = [ stdenv.lib.maintainers.urkud ];
+    description = "ROOT - A data analysis framework";
+    homepage = http://root.cern.ch/drupal/;
     platforms = stdenv.lib.platforms.mesaPlatforms;
   };
 }
