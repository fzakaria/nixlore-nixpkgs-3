From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] zfp: use meta.cmakeConfigModules
Date: Sat, 26 Dec 2026 20:33:18 +0000
Message-ID: <607759.patch.038868146ac9@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/038868146ac9a9defef4946ef50d684a1855cf43
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zf/zfp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zf/zfp/package.nix b/pkgs/by-name/zf/zfp/package.nix
index b4c8279f2c7e..9d284484b0fd 100644
--- a/pkgs/by-name/zf/zfp/package.nix
+++ b/pkgs/by-name/zf/zfp/package.nix
@@ -93,7 +93,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     inherit bitStreamWordSize;
     tests = {
       cmake-config = testers.hasCmakeConfigModules {
-        moduleNames = [ "zfp" ];
         package = finalAttrs.finalPackage;
       };
     };
@@ -107,5 +106,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     # 64-bit only
     platforms = [ lib.systems.inspect.patterns.is64bit ];
     mainProgram = "zfp";
+    cmakeConfigModules = [ "zfp" ];
   };
 })
