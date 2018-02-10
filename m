From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/55] vms module: remove allowShell
Date: Sat, 10 Feb 2018 22:15:00 +0000
Message-ID: <34823.patch.f76fb81d73cf@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/f76fb81d73cfacbb19f44e9ce95eebbc2fdcf17e
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 3987fb04772a..69182515a39a 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -120,7 +120,9 @@ let
       "/nix/store" = {
         device = "store";
         fsType = "9p";
-        # TODO: review these options, the first 3 come from containers.nix and the last one from http://serverfault.com/a/757770
+        # TODO: optimize the size given in msize by highly evolved trial-and-failure
+        # Warning: cache=loose works only because this mount is read-only. Do
+        # not copy this over to `shared`
         options = [ "trans=virtio" "version=9p2000.L" "cache=loose" "msize=262144" ];
       };
     };
@@ -147,7 +149,6 @@ let
       # TODO: handle shared and persisted
       # TODO: repair the nix db (like with regInfo @qemu-vm.nix?)
       # TODO: DO NOT BE STUPID AND GIVE ACCESS TO ALL THE STORE, ie. s_/nix/store_$store_
-      # TODO: remove allowShell=1
 
       ${pkgs.qemu}/bin/qemu-kvm \
         -name ${name} \
@@ -160,7 +161,7 @@ let
         -netdev type=tap,id=net0,ifname=vm-${name},script=no,dscript=no -device virtio-net-pci,netdev=net0 \
         -kernel ${toplevel}/kernel \
         -initrd ${toplevel}/initrd \
-        -append "$(cat ${toplevel}/kernel-params) init=${toplevel}/init console=ttyS0 allowShell=1" \
+        -append "$(cat ${toplevel}/kernel-params) init=${toplevel}/init console=ttyS0" \
         $@
     '';
 
