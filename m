From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/54] cudaPackages.rmm: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:49 +0000
Message-ID: <607221.patch.199e7d7cfac0@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/199e7d7cfac0587b281a8be84b6757b58b2badd8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134449.yM1GjE-JecBn4Klbufxo1u5WAiMuAK2fCRkJZDNPhyU@z>

---
 pkgs/development/cuda-modules/packages/rmm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/rmm.nix b/pkgs/development/cuda-modules/packages/rmm.nix
index 1393310913f2..5a68baa66ee7 100644
--- a/pkgs/development/cuda-modules/packages/rmm.nix
+++ b/pkgs/development/cuda-modules/packages/rmm.nix
@@ -79,7 +79,6 @@ backendStdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "rmm" ];
       package = finalAttrs.finalPackage;
       # find_dependency(CUDAToolkit) in the installed config needs nvcc
       nativeBuildInputs = [ cuda_nvcc ];
@@ -113,5 +112,6 @@ backendStdenv.mkDerivation (finalAttrs: {
     badPlatforms = _cuda.lib._mkMetaBadPlatforms finalAttrs;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
     teams = [ lib.teams.cuda ];
+    cmakeConfigModules = [ "rmm" ];
   };
 })
