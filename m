From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/55] vms module: now boots
Date: Sat, 10 Feb 2018 22:14:54 +0000
Message-ID: <34823.patch.08c797c10837@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/08c797c108373e79a96371969bf1cfec14bd321a
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 4e507ab3cdeb..a5b9004f654b 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -85,7 +85,10 @@ let
   extraConfig = name: {
     boot.loader.grub.enable = false;
 
-    boot.initrd.kernelModules = [ "virtio" "virtio_pci" "virtio_net" "virtio_rng" "virtio_blk" "virtio_console" ];
+    boot.initrd.kernelModules = [
+      "virtio" "virtio_pci" "virtio_net" "virtio_rng" "virtio_blk"
+      "virtio_console" "9p" "9pnet" "9pnet_virtio"
+    ];
     boot.initrd.extraUtilsCommands =
       ''
         # Need mke2fs in the initrd
