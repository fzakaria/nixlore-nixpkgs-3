From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] cfitsio: add {pkg,cmake}ConfigModules and tests
Date: Sun, 27 Dec 2026 04:26:29 +0000
Message-ID: <607904.patch.333f397ca0a4@nixpkgs.nixlore.dev>
In-Reply-To: <607904@nixpkgs.nixlore.dev>
References: <607904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607904/commits/333f397ca0a41d4894c8c67464cbb3b24f753201
X-GitHub-Login: vpayno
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
