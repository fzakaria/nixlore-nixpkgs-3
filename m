From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] opencl-clhpp: use meta.{pkg,cmake}ConfigModules, add test
Date: Sat, 26 Dec 2026 20:33:03 +0000
Message-ID: <607759.patch.273c63a33ca1@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/273c63a33ca1ba4cab97243eb9e1b54e567cc254
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencl-clhpp/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencl-clhpp/package.nix b/pkgs/by-name/op/opencl-clhpp/package.nix
index 0ef6776ff350..2e1459f9125f 100644
--- a/pkgs/by-name/op/opencl-clhpp/package.nix
+++ b/pkgs/by-name/op/opencl-clhpp/package.nix
@@ -43,8 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests = {
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
-      moduleNames = [ "OpenCL-CLHPP" ];
       # Package version does not match the pkg-config module version.
+      versionCheck = false;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
     };
   };
 
@@ -54,5 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.xokdvium ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "OpenCL-CLHPP" ];
+    cmakeConfigModules = [ "OpenCLHeadersCpp" ];
   };
 })
