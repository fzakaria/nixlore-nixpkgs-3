From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/55] vms module: wip
Date: Sat, 10 Feb 2018 22:14:51 +0000
Message-ID: <34823.patch.c4c8ebf66b72@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/c4c8ebf66b72ab261bad614df46a1d426153b4f4
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 46 +++++++++++++++++++++-------
 1 file changed, 35 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 6790a1c7626b..1124f08b92ab 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -84,6 +84,17 @@ let
 
   extraConfig = name: {
     boot.loader.grub.enable = false;
+    boot.initrd.kernelModules = [ "virtio" ];
+
+    fileSystems = {
+      "/".device = "/dev/vda";
+      "/nix/store" = {
+        device = "store";
+        fsType = "9p";
+        # TODO: review these options, the first 3 come from containers.nix and the last one from http://serverfault.com/a/757770
+        options = [ "trans=virtio" "version=9p2000.L" "cache=loose" "msize=262144" ];
+      };
+    };
 
     networking = {
       hostName = mkDefault name;
@@ -104,31 +115,33 @@ let
   startVM = name:
     let mcfg = cfg.machines.${name}; in
     ''
-      #!${pkgs.stdenv.shell}
+      image="${cfg.imagesPath}/${name}.img"
+      console="${cfg.consolePath}/${name}"
+      store="${cfg.storesPath}/${name}"
+      persist="${cfg.persistPath}/${name}"
 
-      image = "${cfg.imagesPath}/${name}.img"
-      store = "${cfg.storesPath}/${name}"
-      persist = "${cfg.persistPath}/${name}"
-      if [ \! -e "$image" ]; then
-        mkdir -p "$store" "$persist"
-        mkdir ${concatStringsSep " " (map (x: "$persist/" + x) mcfg.persistent)}
+      mkdir -p "$store" "$persist" "${cfg.imagesPath}" "${cfg.consolePath}"
+      mkdir -p ${concatStringsSep " " (map (x: "\"$persist" + x + "\"") mcfg.persistent)}
 
-        mkdir -p "${cfg.imagesPath}"
+      if [ \! -e "$image" ]; then
         ${pkgs.qemu}/bin/qemu-img create -f qcow2 "$image" \
           ${toString mcfg.diskSize}M || exit 1
       fi
 
       # TODO: handle shared and persisted
       # TODO: Have a look at regInfo (@qemu-vm.nix) and understand what it's doing
+      # TODO: DO NOT BE STUPID AND GIVE ACCESS TO ALL THE STORE, ie. s_/nix/store_$store_
       exec ${pkgs.qemu}/bin/qemu-kvm \
         -name ${name} \
+        -nographic \
+        -serial unix:"$console",server,nowait \
         -m ${toString mcfg.memorySize} \
         ${optionalString (pkgs.stdenv.system == "x86_64-linux") "-cpu kvm64"} \
-        -virtfs local,path="$store",security_model=none,mount_tag=store \
-        -drive file="$image",if=virtio \
+        -virtfs local,path="/nix/store",security_model=none,mount_tag=store \
+        -drive file="$image",if=virtio,media=disk \
         -kernel ${mcfg.config.system.build.toplevel}/kernel \
         -initrd ${mcfg.config.system.build.toplevel}/initrd \
-        -append "$(cat ${mcfg.config.system.build.toplevel}/kernel-params) init=${mcfg.config.system.build.toplevel}/init console=ttyS0 \
+        -append "$(cat ${mcfg.config.system.build.toplevel}/kernel-params) init=${mcfg.config.system.build.toplevel}/init console=ttyS0 allowShell=1" \
         $@
     '';
 
@@ -180,6 +193,17 @@ in
       default = "/var/lib/vm/stores";
       description = "Path to the stores";
     };
+    consolePath = mkOption {
+      type = types.str;
+      default = "/var/lib/vm/consoles";
+      description =
+        ''
+          Path to unix-domain sockets with the serial consoles of the VMs. Use
+          <command>nc -U
+          <replaceable>/var/lib/vm/consoles/vmname</replaceable></command>
+          to connect.
+        '';
+    };
 
     machines = mkOption {
       type = types.attrsOf (types.submodule machineOpts);
