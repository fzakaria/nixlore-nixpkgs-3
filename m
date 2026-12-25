From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/54] cudaPackages.raft: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:48 +0000
Message-ID: <607221.patch.f525283ff630@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/f525283ff630360025fbfe939d58d1a7140c5d0f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134448.sDvn8poURVoUJ8qqwm9vHA_BOAY-YL6Ieztq-YNBIXc@z>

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
