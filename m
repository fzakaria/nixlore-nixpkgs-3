From: "Bart Bakker" <bart@thesoftwarecraft.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia: blacklist i2c_nvidia_gpu
Date: Wed, 25 Sep 2019 19:38:53 +0000
Message-ID: <69429.patch.1be5ea31ee75@nixpkgs.nixlore.dev>
In-Reply-To: <69429@nixpkgs.nixlore.dev>
References: <69429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69429/commits/1be5ea31ee75495aaa18ca7af583879d86de4dde
X-GitHub-Login: bjpbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Loading kernel module i2c_nvidia_gpu causes a long delay (timeout on
udev-settle) on kernel 5.x.
---
 nixos/modules/hardware/video/nvidia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 3ab2afc97407..becd441d000e 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -203,7 +203,7 @@ in
         KERNEL=="nvidia_uvm", RUN+="${pkgs.runtimeShell} -c 'mknod -m 666 /dev/nvidia-uvm c $(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 0'"
       '';
 
-    boot.blacklistedKernelModules = [ "nouveau" "nvidiafb" ];
+    boot.blacklistedKernelModules = [ "nouveau" "nvidiafb" "i2c_nvidia_gpu" ];
 
     services.acpid.enable = true;
 
