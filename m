From: "sorki" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: handle ide diskInterface properly
Date: Sun, 20 Dec 2026 12:50:49 +0000
Message-ID: <605056.patch.69dd5e20a7d7@nixpkgs.nixlore.dev>
In-Reply-To: <605056@nixpkgs.nixlore.dev>
References: <605056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605056/commits/69dd5e20a7d7aa3f459c0fc7871ea04b015d76d1
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes a case of
`virtualisation.qemu.diskInterface = "ide";`
using virtio interface instead of `ide-hd` due to a missing
branch.
---
 nixos/modules/virtualisation/qemu-vm.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index fcf1b3d19546..d8879bb86f8e 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -106,8 +106,12 @@ let
       device =
         if cfg.qemu.diskInterface == "scsi" then
           "-device lsi53c895a -device scsi-hd,${deviceOpts}"
+        else if cfg.qemu.diskInterface == "virtio" then
+          "-device virtio-blk-pci,${deviceOpts}"
+        else if cfg.qemu.diskInterface == "ide" then
+          "-device ide-hd,${deviceOpts}"
         else
-          "-device virtio-blk-pci,${deviceOpts}";
+          throw "Missing -device implementation for config.qemu.diskInterface=${cfg.qemu.diskInterface}";
     in
     "-drive ${driveOpts} ${device}";
 
