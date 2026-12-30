From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opencv: add {pkg,cmake}ConfigModules and tests
Date: Wed, 30 Dec 2026 11:44:32 +0000
Message-ID: <609401.patch.0310fa9161da@nixpkgs.nixlore.dev>
In-Reply-To: <609401@nixpkgs.nixlore.dev>
References: <609401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609401/commits/0310fa9161da40be63ce83b6efcb4ba0f3d33b4f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230114432.TW_D4t0jnKNj4VmxOZN8Vw7fF8uAAT7xo5gYEFgeC90@z>

---
 pkgs/development/libraries/opencv/4.x.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 81b33fb1693f..e8462693fd79 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -89,6 +89,7 @@
 
   bzip2,
   callPackage,
+  testers,
 }@inputs:
 
 let
@@ -289,7 +290,7 @@ let
 
 in
 
-effectiveStdenv.mkDerivation {
+effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "opencv";
   inherit version src;
 
@@ -648,6 +649,12 @@ effectiveStdenv.mkDerivation {
           ;
         inherit opencv4;
       };
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+      };
     }
     // optionalAttrs (!effectiveStdenv.hostPlatform.isDarwin) {
       inherit qimgv;
@@ -666,5 +673,7 @@ effectiveStdenv.mkDerivation {
     license = if enableUnfree then lib.licenses.unfree else lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ basvandijk ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "opencv4" ];
+    cmakeConfigModules = [ "OpenCV" ];
   };
-}
+})
