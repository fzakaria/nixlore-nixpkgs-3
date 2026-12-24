From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencv: fix cuda build
Date: Thu, 24 Dec 2026 21:45:14 +0000
Message-ID: <607053.patch.0e302ec8f3f5@nixpkgs.nixlore.dev>
In-Reply-To: <607053@nixpkgs.nixlore.dev>
References: <607053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607053/commits/0e302ec8f3f57a2fe0aeaebab0293650490f1c69
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/libraries/opencv/4.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 0a8bf4b4d7d5..7c3ad280f9a3 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -534,6 +534,7 @@ effectiveStdenv.mkDerivation {
     (cmakeFeature "CUDA_ARCH_PTX" (last cudaCapabilities))
 
     (cmakeOptionType "path" "NVIDIA_OPTICAL_FLOW_2_0_HEADERS_PATH" nvidia-optical-flow-sdk.outPath)
+    (cmakeOptionType "filepath" "CUDA_CUDA_LIBRARY" "${cudaPackages.cuda_cudart}/lib/stubs/libcuda.so")
   ]
   ++ optionals effectiveStdenv.hostPlatform.isDarwin [
     (cmakeBool "WITH_OPENCL" false)
