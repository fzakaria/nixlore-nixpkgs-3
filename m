From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/54] materialx: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:25 +0000
Message-ID: <607221.patch.c33cc305c65b@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/c33cc305c65b459fdc7581b4637fe211471411e3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134425.3_GG6mgOw0nERuSfANKFZvTNIWJmbpGZCI0Ez7hMotE@z>

---
 pkgs/by-name/ma/materialx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/materialx/package.nix b/pkgs/by-name/ma/materialx/package.nix
index dbb9473444bc..e4292efec557 100644
--- a/pkgs/by-name/ma/materialx/package.nix
+++ b/pkgs/by-name/ma/materialx/package.nix
@@ -72,7 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       cmake-config = testers.hasCmakeConfigModules {
-        moduleNames = [ "MaterialX" ];
         package = finalAttrs.finalPackage;
       };
     };
@@ -85,5 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ gador ];
     platforms = lib.platforms.unix;
     license = lib.licenses.asl20;
+    cmakeConfigModules = [ "MaterialX" ];
   };
 })
