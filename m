From: "sorki" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: handle ide diskInterface properly
Date: Sun, 20 Dec 2026 12:50:49 +0000
Message-ID: <605056.patch.a45e42c2f31a@nixpkgs.nixlore.dev>
In-Reply-To: <605056@nixpkgs.nixlore.dev>
References: <605056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605056/commits/a45e42c2f31ac5a0ebf09e609ebede8608ee6d0d
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes a case of
`virtualisation.qemu.diskInterface = "ide";`
using virtio interface instead of `ide-hd` due to a missing
branch.
---
 nixos/modules/virtualisation/qemu-vm.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index fcf1b3d19546..7837aed14f40 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -106,8 +106,10 @@ let
       device =
         if cfg.qemu.diskInterface == "scsi" then
           "-device lsi53c895a -device scsi-hd,${deviceOpts}"
+        else if cfg.qemu.diskInterface == "virtio" then
+          "-device virtio-blk-pci,${deviceOpts}"
         else
-          "-device virtio-blk-pci,${deviceOpts}";
+          "-device ide-hd,${deviceOpts}";
     in
     "-drive ${driveOpts} ${device}";
 
