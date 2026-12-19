From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/qemu-vm: add "ahci" to virtualisation.qemu.diskInterface
Date: Sat, 19 Dec 2026 14:16:46 +0000
Message-ID: <604676.patch.0dbbb8a22385@nixpkgs.nixlore.dev>
In-Reply-To: <604676@nixpkgs.nixlore.dev>
References: <604676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604676/commits/0dbbb8a223858649fb9e8122404bf60eee497f87
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some firmware passed to QEMU via virtualisation.bios (such as coreboot)
lacks virtio and SCSI drivers, and needs an AHCI disk to boot.

Assisted-by: Antigravity 1.5.3 (Gemini Neon)
---
 nixos/modules/virtualisation/qemu-vm.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index fcf1b3d19546..5ad8abe3d1a8 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -106,6 +106,8 @@ let
       device =
         if cfg.qemu.diskInterface == "scsi" then
           "-device lsi53c895a -device scsi-hd,${deviceOpts}"
+        else if cfg.qemu.diskInterface == "ahci" then
+          "-device ich9-ahci -device ide-hd,${deviceOpts}"
         else
           "-device virtio-blk-pci,${deviceOpts}";
     in
@@ -850,6 +852,7 @@ in
           "virtio"
           "scsi"
           "ide"
+          "ahci"
         ];
         default = "virtio";
         example = "scsi";
@@ -1226,7 +1229,12 @@ in
     };
 
     boot.initrd.availableKernelModules =
-      optional (cfg.qemu.diskInterface == "scsi") "sym53c8xx" ++ optional (cfg.tpm.enable) "tpm_tis";
+      optional (cfg.qemu.diskInterface == "scsi") "sym53c8xx"
+      ++ optionals (cfg.qemu.diskInterface == "ahci") [
+        "ahci"
+        "sd_mod"
+      ]
+      ++ optional (cfg.tpm.enable) "tpm_tis";
 
     virtualisation.additionalPaths = [ config.system.build.toplevel ];
 
