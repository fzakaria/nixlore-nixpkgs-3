From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/54] nativefiledialog-extended: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:29 +0000
Message-ID: <607221.patch.f3657e67fec5@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/f3657e67fec54a84f67c89e59a8748799f4949bd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134429.kEmGVkZTuVyysm9_gCugyE24gMlnGdwaFUFXGAaajco@z>

---
 pkgs/by-name/na/nativefiledialog-extended/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/nativefiledialog-extended/package.nix b/pkgs/by-name/na/nativefiledialog-extended/package.nix
index 4e42acaf486e..a66a1d52a847 100644
--- a/pkgs/by-name/na/nativefiledialog-extended/package.nix
+++ b/pkgs/by-name/na/nativefiledialog-extended/package.nix
@@ -55,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests = {
     cmake-config = testers.hasCmakeConfigModules {
       package = finalAttrs.finalPackage;
-      moduleNames = [ "nfd" ];
     };
   };
 
@@ -71,5 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.zlib;
     maintainers = with lib.maintainers; [ yzx9 ];
     platforms = with lib.platforms; linux ++ darwin;
+    cmakeConfigModules = [ "nfd" ];
   };
 })
