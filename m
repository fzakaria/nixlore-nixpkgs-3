From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/54] blosc2: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:05 +0000
Message-ID: <607221.patch.5d9c5a6019f3@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/5d9c5a6019f31ea5adc5733cad259e1dc0a18f47
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134405.KdMdaPny88kxnx7uDGTNin8ZAnU0oTPcmdeDmSW6S50@z>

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
