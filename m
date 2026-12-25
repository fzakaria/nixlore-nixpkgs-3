From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/54] cudaPackages.raft: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:48 +0000
Message-ID: <607221.patch.af9341c1929d@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/af9341c1929d24f362b14a72daf74e4aecf03966
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134448.wwtvLGPakbSwprfD9FObXalnAwZOIb_SiVk_f4wUHCI@z>

---
 pkgs/development/cuda-modules/packages/raft.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/raft.nix b/pkgs/development/cuda-modules/packages/raft.nix
index fcf8c1480dd6..e0ddf7d499a0 100644
--- a/pkgs/development/cuda-modules/packages/raft.nix
+++ b/pkgs/development/cuda-modules/packages/raft.nix
@@ -101,7 +101,6 @@ backendStdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "raft" ];
       package = finalAttrs.finalPackage;
       # find_dependency(CUDAToolkit) in the installed config needs nvcc
       nativeBuildInputs = [ cuda_nvcc ];
@@ -146,5 +145,6 @@ backendStdenv.mkDerivation (finalAttrs: {
     badPlatforms = _cuda.lib._mkMetaBadPlatforms finalAttrs;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
     teams = [ lib.teams.cuda ];
+    cmakeConfigModules = [ "raft" ];
   };
 })
