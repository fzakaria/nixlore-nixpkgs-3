From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/55] vms module: add screen-able pty
Date: Sat, 10 Feb 2018 22:14:55 +0000
Message-ID: <34823.patch.40b71f63d4bb@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/40b71f63d4bbc61501b4f65aa427146ca6b624b2
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 34 +++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index a5b9004f654b..88f064e0366c 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -167,7 +167,7 @@ let
   startVM = name: let mcfg = cfg.machines.${name}; in
     ''
       image="${cfg.imagesPath}/${name}.img"
-      console="${cfg.consolePath}/${name}"
+      console="${cfg.consolePath}/${name}.unix"
       store="${cfg.storesPath}/${name}"
       persist="${cfg.persistPath}/${name}"
 
@@ -175,6 +175,7 @@ let
       mkdir -p ${concatStringsSep " " (map (x: "\"$persist" + x + "\"") mcfg.persistent)}
 
       if [ \! -e "$image" ]; then
+        # TODO: auto-cleanup the image when the VM is removed from configuration
         ${pkgs.qemu}/bin/qemu-img create -f qcow2 "$image" \
           ${toString mcfg.diskSize}M || exit 1
       fi
@@ -254,6 +255,10 @@ in
           system, allowing it to be started and stopped via
           <command>systemctl</command>.
 
+          Access to the serial console of the VM can be found using
+          <command>screen
+          <replaceable>vms.consolePath</replaceable>/<replaceable>vmname</replaceable></command>.
+
           Please note VMs are heavily identified by their name, so the key
           should not be changed light-heartedly.
         '';
@@ -261,11 +266,28 @@ in
   };
 
   config =
-    let unit = name: {
-      description = "VM '${name}'";
-      script = startVM name;
-    }; in
+    let
+      unit = name: {
+        description = "VM '${name}'";
+        script = startVM name;
+        wantedBy = [ "multi-user.target" ];
+      };
+      consoleUnit = name: {
+        description = "Console for VM '${name}'";
+        script =
+          ''
+            # Wait until the VM has had time to startup
+            sleep 1
+            exec ${pkgs.socat}/bin/socat PTY,link="${cfg.consolePath}/${name}" "${cfg.consolePath}/${name}.unix"
+          '';
+        partOf = [ "vm-${name}.service" ];
+        after = [ "vm-${name}.service" ];
+        wantedBy = [ "vm-${name}.service" ];
+      };
+    in
   mkIf (cfg.machines != {}) {
-    systemd.services = mapAttrs' (name: _: nameValuePair "vm-${name}" (unit name)) cfg.machines;
+    systemd.services =
+      mapAttrs' (name: _: nameValuePair "vm-${name}" (unit name)) cfg.machines //
+      mapAttrs' (name: _: nameValuePair "vm-${name}-console" (consoleUnit name)) cfg.machines;
   };
 }
