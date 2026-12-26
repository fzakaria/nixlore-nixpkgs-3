From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] c-blosc2: use meta.cmakeConfigModules
Date: Sat, 26 Dec 2026 20:32:37 +0000
Message-ID: <607759.patch.bcb82db1ccca@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/bcb82db1ccca9f5b2886d1ea9af07bb4573f7715
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c-/c-blosc2/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/c-/c-blosc2/package.nix b/pkgs/by-name/c-/c-blosc2/package.nix
index f4157e2a4390..4594f6c3fa0b 100644
--- a/pkgs/by-name/c-/c-blosc2/package.nix
+++ b/pkgs/by-name/c-/c-blosc2/package.nix
@@ -66,11 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru.tests = {
-    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "Blosc2" ];
-      package = finalAttrs.finalPackage;
-    };
+    pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+    cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage; };
   };
 
   meta = {
@@ -78,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.blosc.org";
     changelog = "https://github.com/Blosc/c-blosc2/releases/tag/v${finalAttrs.version}";
     pkgConfigModules = [ "blosc2" ];
+    cmakeConfigModules = [ "Blosc2" ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ ris ];
