From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] ollama: fix cuda build
Date: Fri, 01 Jan 2027 09:53:00 +0000
Message-ID: <610097.patch.9fc43e15900d@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/9fc43e15900d8159cd639909797bb3e0887ffe4a
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 5f51998ffc2899bf666c538fa02c5726c9f4aac2)
---
 pkgs/by-name/ol/ollama/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index d65d0d478a5f..29b81997a140 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -82,6 +82,7 @@ let
     cudaPackages.cuda_cudart
     cudaPackages.libcublas
     cudaPackages.cccl
+    cudaPackages.cuda_nvml_dev # nvml.h
   ];
 
   vulkanLibs = [
