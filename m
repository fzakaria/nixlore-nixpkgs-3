From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nvidia: Allow use of the beta driver
Date: Sun, 31 Jan 2016 13:30:26 +0000
Message-ID: <12719.patch.03f37679a8d1@nixpkgs.nixlore.dev>
In-Reply-To: <12719@nixpkgs.nixlore.dev>
References: <12719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12719/commits/03f37679a8d1b45565b229196accfa88f9be748b
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 711576982ec3..8514f765e610 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -14,6 +14,8 @@ let
   nvidiaForKernel = kernelPackages:
     if elem "nvidia" drivers then
         kernelPackages.nvidia_x11
+    else if elem "nvidiaBeta" drivers then
+        kernelPackages.nvidia_x11_beta
     else if elem "nvidiaLegacy173" drivers then
       kernelPackages.nvidia_x11_legacy173
     else if elem "nvidiaLegacy304" drivers then
