From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] modules/virtualisation/qemu-vm: set console baudrate to 115200
Date: Sat, 05 May 2018 12:19:51 +0000
Message-ID: <40004.patch.d19c12d68308@nixpkgs.nixlore.dev>
In-Reply-To: <40004@nixpkgs.nixlore.dev>
References: <40004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40004/commits/d19c12d683081e1ecd636fed74555515860a101f
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index c788f3ff8baf..f7ec5b088c1b 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -27,7 +27,7 @@ let
 
   # enable both serial console and tty0. select preferred console (last one) based on cfg.graphics
   kernelConsoles = let
-    consoles = [ "console=${qemuSerialDevice}" "console=tty0" ];
+    consoles = [ "console=${qemuSerialDevice},115200n8" "console=tty0" ];
     in lib.concatStringsSep " " (if cfg.graphics then consoles else reverseList consoles);
 
   # XXX: This is very ugly and in the future we really should use attribute
