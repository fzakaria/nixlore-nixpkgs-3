From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/55] vms module: restrict guest store to strict minimum
Date: Sat, 10 Feb 2018 22:15:05 +0000
Message-ID: <34823.patch.3c331c15a602@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/3c331c15a602a6709ab9d73451889ca168dc1ba5
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 8ff311002189..4bd964df606a 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -152,7 +152,6 @@ let
       toplevel = mcfg.config.system.build.toplevel;
     in
     # TODO: repair the nix db (like with regInfo @qemu-vm.nix?)
-    # TODO: DO NOT BE STUPID AND GIVE ACCESS TO ALL THE STORE, ie. s_/nix/store_$store_ , cf make-disk-image.nix
     concatStringsSep " " (
       [ # Generic configuration
         ''${pkgs.qemu}/bin/qemu-kvm''
@@ -163,7 +162,7 @@ let
         ''-nographic -serial unix:"$console",server,nowait''
         # File systems
         ''-drive file="$image",if=virtio,media=disk''
-        ''-virtfs local,path="/nix/store",security_model=none,mount_tag=store''
+        ''-virtfs local,path="$store",security_model=none,mount_tag=store''
         # Network
         ''-netdev type=tap,id=net0,ifname=vm-${name},script=no,dscript=no''
         ''-device virtio-net-pci,netdev=net0,mac=${mcfg.mac}''
@@ -184,9 +183,29 @@ let
       store="${cfg.storesPath}/${name}"
       persist="${cfg.persistPath}/${name}"
 
-      mkdir -p "$store" "$persist" "${cfg.imagesPath}" "${cfg.consolePath}"
+      # Generate paths
+      mkdir -p "$persist" "${cfg.imagesPath}" "${cfg.consolePath}"
       mkdir -p ${concatStringsSep " " (map (x: "\"$persist" + x + "\"") mcfg.persistent)}
 
+      # Regenerate store
+      for path in $(ls "$store"); do
+        ${pkgs.busybox}/bin/umount "$store/$path" > /dev/null 2>&1 || true
+        if [ -d "$store/$path" ]; then
+          rmdir "$store/$path"
+        else
+          rm "$store/$path"
+        fi
+      done
+      for path in $(${pkgs.nix}/bin/nix-store -qR "${mcfg.config.system.build.toplevel}"); do
+        npath="$(echo "$path" | sed "s*/nix/store*$store*")"
+        if [ -d "$path" ]; then
+          mkdir "$npath"
+        else
+          touch "$npath"
+        fi
+        ${pkgs.busybox}/bin/mount --bind "$path" "$npath"
+      done
+
       if [ \! -e "$image" ]; then
         # TODO: auto-cleanup the image when the VM is removed from configuration
         ${pkgs.qemu}/bin/qemu-img create -f qcow2 "$image" \
@@ -296,7 +315,8 @@ in
         script =
           ''
             # Wait until the VM has had time to startup
-            sleep 1
+            # TODO: make this service actually start only after qemu has started?
+            sleep 60
             exec ${pkgs.socat}/bin/socat PTY,link="${cfg.consolePath}/${name}" "${cfg.consolePath}/${name}.unix"
           '';
         partOf = [ "vm-${name}.service" ];
