From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cfitsio: add {pkg,cmake}ConfigModules and tests
Date: Sat, 26 Dec 2026 14:59:49 +0000
Message-ID: <607665.patch.333f397ca0a4@nixpkgs.nixlore.dev>
In-Reply-To: <607665@nixpkgs.nixlore.dev>
References: <607665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607665/commits/333f397ca0a41d4894c8c67464cbb3b24f753201
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfitsio/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/cf/cfitsio/package.nix b/pkgs/by-name/cf/cfitsio/package.nix
index 9e4d44eb2f49..a31499903707 100644
--- a/pkgs/by-name/cf/cfitsio/package.nix
+++ b/pkgs/by-name/cf/cfitsio/package.nix
@@ -8,6 +8,7 @@
   bzip2,
   curl,
   zlib,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -81,6 +82,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = gitUpdater { rev-prefix = "${finalAttrs.pname}-"; };
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
   };
 
   __structuredAttrs = true;
@@ -104,5 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
       xbreak
     ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "cfitsio" ];
+    cmakeConfigModules = [ "cfitsio" ];
   };
 })
