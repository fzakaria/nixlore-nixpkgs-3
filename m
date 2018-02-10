From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/55] vms module: detect /dev/vda
Date: Sat, 10 Feb 2018 22:14:52 +0000
Message-ID: <34823.patch.825f7e09791b@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/825f7e09791b556569fd04da65fc97543f9decfc
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 44 ++++++++++++++++------------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 1124f08b92ab..455a9b40fbb4 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -84,7 +84,7 @@ let
 
   extraConfig = name: {
     boot.loader.grub.enable = false;
-    boot.initrd.kernelModules = [ "virtio" ];
+    boot.initrd.kernelModules = [ "virtio" "virtio_pci" "virtio_net" "virtio_rng" "virtio_blk" "virtio_console" ];
 
     fileSystems = {
       "/".device = "/dev/vda";
@@ -112,8 +112,30 @@ let
     };
   };
 
-  startVM = name:
-    let mcfg = cfg.machines.${name}; in
+  qemuCommand = name:
+    let
+      mcfg = cfg.machines.${name};
+      toplevel = mcfg.config.system.build.toplevel;
+    in
+    ''
+      # TODO: handle shared and persisted
+      # TODO: repair the nix db (like with regInfo @qemu-vm.nix?)
+      # TODO: DO NOT BE STUPID AND GIVE ACCESS TO ALL THE STORE, ie. s_/nix/store_$store_
+      ${pkgs.qemu}/bin/qemu-kvm \
+        -name ${name} \
+        -nographic \
+        -serial unix:"$console",server,nowait \
+        -m ${toString mcfg.memorySize} \
+        ${optionalString (pkgs.stdenv.system == "x86_64-linux") "-cpu kvm64"} \
+        -virtfs local,path="/nix/store",security_model=none,mount_tag=store \
+        -drive file="$image",if=virtio,media=disk \
+        -kernel ${toplevel}/kernel \
+        -initrd ${toplevel}/initrd \
+        -append "$(cat ${toplevel}/kernel-params) init=${toplevel}/init console=ttyS0 allowShell=1" \
+        $@
+    '';
+
+  startVM = name: let mcfg = cfg.machines.${name}; in
     ''
       image="${cfg.imagesPath}/${name}.img"
       console="${cfg.consolePath}/${name}"
@@ -128,21 +150,7 @@ let
           ${toString mcfg.diskSize}M || exit 1
       fi
 
-      # TODO: handle shared and persisted
-      # TODO: Have a look at regInfo (@qemu-vm.nix) and understand what it's doing
-      # TODO: DO NOT BE STUPID AND GIVE ACCESS TO ALL THE STORE, ie. s_/nix/store_$store_
-      exec ${pkgs.qemu}/bin/qemu-kvm \
-        -name ${name} \
-        -nographic \
-        -serial unix:"$console",server,nowait \
-        -m ${toString mcfg.memorySize} \
-        ${optionalString (pkgs.stdenv.system == "x86_64-linux") "-cpu kvm64"} \
-        -virtfs local,path="/nix/store",security_model=none,mount_tag=store \
-        -drive file="$image",if=virtio,media=disk \
-        -kernel ${mcfg.config.system.build.toplevel}/kernel \
-        -initrd ${mcfg.config.system.build.toplevel}/initrd \
-        -append "$(cat ${mcfg.config.system.build.toplevel}/kernel-params) init=${mcfg.config.system.build.toplevel}/init console=ttyS0 allowShell=1" \
-        $@
+      exec ${qemuCommand name}
     '';
 
 in
