From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/54] cudaPackages.cuvs: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:47 +0000
Message-ID: <607221.patch.dae7640eb536@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/dae7640eb536cf365963d9df097333bc79133efc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134447.w09k-xahQcsPfnAZmabzCkpjb8aFwyHaNiUAz6uOC1g@z>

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
