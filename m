From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/55] vms module: start config
Date: Sat, 10 Feb 2018 22:14:50 +0000
Message-ID: <34823.patch.316ca7a9dac7@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/316ca7a9dac74ca5d17e28061e4eed0bd92def8e
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 77 ++++++++++++++++++++++------
 1 file changed, 62 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index e1e1a39ce6bb..6790a1c7626b 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -5,6 +5,8 @@ with lib;
 let
   cfg = config.vms;
 
+  system = config.nixpkgs.system;
+
   machineOpts = { name, config, ... }: {
     options = {
       # TODO: allow leaving these field unset and auto-fill it with a valid value
@@ -72,21 +74,7 @@ let
           merge = loc: defs: (import ../../lib/eval-config.nix {
             inherit system;
             modules =
-              let extraConfig =
-                { networking = {
-                    hostName = mkDefault name;
-                    useDHCP = false;
-                    defaultGateway = cfg.ip4.address;
-                    defaultGateway6 = cfg.ip6.address;
-                    interfaces.eth0 = {
-                      ip4.address = cfg.${name}.ip4;
-                      ip4.prefixLength = cfg.ip4.prefixLength;
-                      ip6.address = cfg.${name}.ip6;
-                      ip6.prefixLength = cfg.ip6.prefixLength;
-                    };
-                  };
-                };
-              in [ extraConfig ] ++ (map (x: x.value) defs);
+              [ (extraConfig name) ] ++ (map (x: x.value) defs);
             prefix = [ "vms" "machines" name ];
           }).config;
         };
@@ -94,6 +82,56 @@ let
     };
   };
 
+  extraConfig = name: {
+    boot.loader.grub.enable = false;
+
+    networking = {
+      hostName = mkDefault name;
+      useDHCP = false;
+      defaultGateway = mkDefault cfg.ip4.address;
+      defaultGateway6 = mkDefault cfg.ip6.address;
+      /* TODO
+      interfaces.eth0 = {
+        ip4.address = cfg.${name}.ip4;
+        ip4.prefixLength = cfg.ip4.prefixLength;
+        ip6.address = cfg.${name}.ip6;
+        ip6.prefixLength = cfg.ip6.prefixLength;
+      };
+      */
+    };
+  };
+
+  startVM = name:
+    let mcfg = cfg.machines.${name}; in
+    ''
+      #!${pkgs.stdenv.shell}
+
+      image = "${cfg.imagesPath}/${name}.img"
+      store = "${cfg.storesPath}/${name}"
+      persist = "${cfg.persistPath}/${name}"
+      if [ \! -e "$image" ]; then
+        mkdir -p "$store" "$persist"
+        mkdir ${concatStringsSep " " (map (x: "$persist/" + x) mcfg.persistent)}
+
+        mkdir -p "${cfg.imagesPath}"
+        ${pkgs.qemu}/bin/qemu-img create -f qcow2 "$image" \
+          ${toString mcfg.diskSize}M || exit 1
+      fi
+
+      # TODO: handle shared and persisted
+      # TODO: Have a look at regInfo (@qemu-vm.nix) and understand what it's doing
+      exec ${pkgs.qemu}/bin/qemu-kvm \
+        -name ${name} \
+        -m ${toString mcfg.memorySize} \
+        ${optionalString (pkgs.stdenv.system == "x86_64-linux") "-cpu kvm64"} \
+        -virtfs local,path="$store",security_model=none,mount_tag=store \
+        -drive file="$image",if=virtio \
+        -kernel ${mcfg.config.system.build.toplevel}/kernel \
+        -initrd ${mcfg.config.system.build.toplevel}/initrd \
+        -append "$(cat ${mcfg.config.system.build.toplevel}/kernel-params) init=${mcfg.config.system.build.toplevel}/init console=ttyS0 \
+        $@
+    '';
+
 in
 
 {
@@ -160,4 +198,13 @@ in
         '';
     };
   };
+
+  config =
+    let unit = name: {
+      description = "VM '${name}'";
+      script = startVM name;
+    }; in
+  mkIf (cfg.machines != {}) {
+    systemd.services = mapAttrs' (name: _: nameValuePair "vm-${name}" (unit name)) cfg.machines;
+  };
 }
