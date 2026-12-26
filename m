From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] cudaPackages.cuvs: use meta.cmakeConfigModules
Date: Sat, 26 Dec 2026 20:33:19 +0000
Message-ID: <607759.patch.41718f277297@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/41718f277297f96c9fed526897d36f063e15f3cd
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/cuvs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/cuvs/package.nix b/pkgs/development/cuda-modules/packages/cuvs/package.nix
index d21db1cfcff9..23689d8b4573 100644
--- a/pkgs/development/cuda-modules/packages/cuvs/package.nix
+++ b/pkgs/development/cuda-modules/packages/cuvs/package.nix
@@ -125,7 +125,6 @@ backendStdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "cuvs" ];
       package = finalAttrs.finalPackage;
       # find_dependency(CUDAToolkit) in the installed config needs nvcc
       nativeBuildInputs = [ cuda_nvcc ];
@@ -172,5 +171,6 @@ backendStdenv.mkDerivation (finalAttrs: {
     badPlatforms = _cuda.lib._mkMetaBadPlatforms finalAttrs;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
     teams = [ lib.teams.cuda ];
+    cmakeConfigModules = [ "cuvs" ];
   };
 })
