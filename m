From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/54] viskores: use meta.{pkg,cmake}ConfigModules, add test
Date: Fri, 25 Dec 2026 13:44:42 +0000
Message-ID: <607221.patch.7afaaeba81c7@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/7afaaeba81c7a8035c385ac7f6ae964894ae0ba1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134442.-4-pjzMXwNUOVDLeH2FB0x8_YH8mFfIw0hefrvNyqZ8@z>

---
 pkgs/by-name/vi/viskores/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/viskores/package.nix b/pkgs/by-name/vi/viskores/package.nix
index 6e48db339efb..71bbfd4b8cd3 100644
--- a/pkgs/by-name/vi/viskores/package.nix
+++ b/pkgs/by-name/vi/viskores/package.nix
@@ -43,9 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "Viskores_INSTALL_SHARE_DIR" "share/viskores")
   ];
 
-  passthru.tests.cmake-config = testers.hasCmakeConfigModules {
-    moduleNames = [ "Viskores" ];
-    package = finalAttrs.finalPackage;
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+    cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage; };
   };
 
   meta = {
@@ -55,5 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ qbisi ];
+    pkgConfigModules = [ "viskores" ];
+    cmakeConfigModules = [ "Viskores" ];
   };
 })
