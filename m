From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/54] xgboost: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:45 +0000
Message-ID: <607221.patch.b6baaf64c8b5@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/b6baaf64c8b5ec2877c46802de216c21b4bb0a8b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134445.18dkCbCoThLLqRa7vJL43FmopyqpbfgftgNZl7iZObQ@z>

---
 pkgs/by-name/xg/xgboost/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index a7ad4b644c32..880aee520af8 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -205,10 +205,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
-    cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "xgboost" ];
-      package = finalAttrs.finalPackage;
-    };
+    cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage; };
   };
 
   meta = {
@@ -218,6 +215,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     mainProgram = "xgboost";
     pkgConfigModules = [ "xgboost" ];
+    cmakeConfigModules = [ "xgboost" ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       nviets
