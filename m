From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: drop "ide" from virtualisation.qemu.diskInterface
Date: Sun, 27 Dec 2026 07:18:16 +0000
Message-ID: <607942.patch.d319b67c3a45@nixpkgs.nixlore.dev>
In-Reply-To: <607942@nixpkgs.nixlore.dev>
References: <607942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607942/commits/d319b67c3a457d3a70ad189a8909c65464e900de
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting virtualisation.qemu.diskInterface to "ide" silently attaches a
virtio disk instead of an IDE disk.

That has been broken since https://github.com/NixOS/nixpkgs/pull/55645
(376b2ef2b83b), which rewrote QEMU drive flags to always pass if=none
and only branch on "scsi", falling back to virtio-blk-pci for every
other value. Nothing in nixpkgs uses "ide".
---
 nixos/modules/virtualisation/qemu-vm.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index fcf1b3d19546..948bfaf9b33a 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -849,7 +849,6 @@ in
         type = types.enum [
           "virtio"
           "scsi"
-          "ide"
         ];
         default = "virtio";
         example = "scsi";
