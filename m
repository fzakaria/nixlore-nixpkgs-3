From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/53] opencl-clhpp: use meta.{pkg,cmake}ConfigModules, add test
Date: Fri, 25 Dec 2026 13:44:31 +0000
Message-ID: <607221.patch.102564355950@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/102564355950b53db188e3229417d121d50d1813
X-GitHub-Login: SFrijters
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
