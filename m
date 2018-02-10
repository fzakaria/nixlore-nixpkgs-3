From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/55] vms module: generate the tap device and add it
Date: Sat, 10 Feb 2018 22:14:56 +0000
Message-ID: <34823.patch.9fba6351a97e@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/9fba6351a97e052c6f0f74691406b7d3f485eef6
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 88f064e0366c..7987d1cc269a 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -150,6 +150,11 @@ let
       # TODO: handle shared and persisted
       # TODO: repair the nix db (like with regInfo @qemu-vm.nix?)
       # TODO: DO NOT BE STUPID AND GIVE ACCESS TO ALL THE STORE, ie. s_/nix/store_$store_
+      # TODO: remove allowShell=1
+
+      # Make the tap device
+      ${pkgs.iproute}/bin/ip tuntap add vm-${name} mode tap
+
       ${pkgs.qemu}/bin/qemu-kvm \
         -name ${name} \
         -nographic \
@@ -158,6 +163,7 @@ let
         ${optionalString (pkgs.stdenv.system == "x86_64-linux") "-cpu kvm64"} \
         -virtfs local,path="/nix/store",security_model=none,mount_tag=store \
         -drive file="$image",if=virtio,media=disk \
+        -netdev type=tap,id=net0,ifname=vm-${name},script=no,dscript=no -device virtio-net-pci,netdev=net0 \
         -kernel ${toplevel}/kernel \
         -initrd ${toplevel}/initrd \
         -append "$(cat ${toplevel}/kernel-params) init=${toplevel}/init console=ttyS0 allowShell=1" \
@@ -289,5 +295,8 @@ in
     systemd.services =
       mapAttrs' (name: _: nameValuePair "vm-${name}" (unit name)) cfg.machines //
       mapAttrs' (name: _: nameValuePair "vm-${name}-console" (consoleUnit name)) cfg.machines;
+
+    networking.interfaces =
+      mapAttrs' (name: _: nameValuePair "vm-${name}" { useDHCP = false; }) cfg.machines;
   };
 }
