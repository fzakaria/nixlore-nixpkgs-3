From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: fix "ide" qemu.diskInterface
Date: Sat, 19 Dec 2026 14:16:46 +0000
Message-ID: <604676.patch.d8604a16bb44@nixpkgs.nixlore.dev>
In-Reply-To: <604676@nixpkgs.nixlore.dev>
References: <604676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604676/commits/d8604a16bb44de42a356c6ab3e465108171995d4
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

virtualisation.qemu.diskInterface already accepts "ide" in its enum, but
driveCmdline didn't handle it.

https://www.qemu.org/docs/master/system/qemu-manpage.html

Assisted-by: Antigravity 1.5.3 (Gemini Neon)
---
 nixos/modules/virtualisation/qemu-vm.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index fcf1b3d19546..53daa799a031 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -106,6 +106,8 @@ let
       device =
         if cfg.qemu.diskInterface == "scsi" then
           "-device lsi53c895a -device scsi-hd,${deviceOpts}"
+        else if cfg.qemu.diskInterface == "ide" then
+          "-device ide-hd,${deviceOpts}"
         else
           "-device virtio-blk-pci,${deviceOpts}";
     in
@@ -1226,7 +1228,12 @@ in
     };
 
     boot.initrd.availableKernelModules =
-      optional (cfg.qemu.diskInterface == "scsi") "sym53c8xx" ++ optional (cfg.tpm.enable) "tpm_tis";
+      optional (cfg.qemu.diskInterface == "scsi") "sym53c8xx"
+      ++ optionals (cfg.qemu.diskInterface == "ide") [
+        "ata_piix"
+        "ahci"
+      ]
+      ++ optional (cfg.tpm.enable) "tpm_tis";
 
     virtualisation.additionalPaths = [ config.system.build.toplevel ];
 
