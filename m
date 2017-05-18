From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-cross: Do a recursive union to make sure we don't loose tests
Date: Thu, 18 May 2017 14:43:24 +0000
Message-ID: <25895.patch.df91297181d0@nixpkgs.nixlore.dev>
In-Reply-To: <25895@nixpkgs.nixlore.dev>
References: <25895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25895/commits/df91297181d0d62da0d090039af52a44ff70467d
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cross.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 31ce31a67595..ad868531598e 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -17,12 +17,12 @@ let
     gmp = nativePlatforms;
   };
 
-  gnuCommon = common // {
+  gnuCommon = lib.recursiveUpdate common {
     buildPackages.gccCrossStageFinal = nativePlatforms;
     coreutils = nativePlatforms;
   };
 
-  linuxCommon = gnuCommon // {
+  linuxCommon = lib.recursiveUpdate gnuCommon {
     buildPackages.gdbCross = nativePlatforms;
 
     bison = nativePlatforms;
@@ -33,7 +33,7 @@ let
     patch = nativePlatforms;
   };
 
-  windowsCommon = gnuCommon // {
+  windowsCommon = lib.recursiveUpdate gnuCommon {
     boehmgc = nativePlatforms;
     guile_1_8 = nativePlatforms;
     libffi = nativePlatforms;
