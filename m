From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/55] vms module: generate taps using nixos configuration
Date: Sat, 10 Feb 2018 22:14:59 +0000
Message-ID: <34823.patch.9b5ace61e460@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/9b5ace61e4603762e7177e66de8856e9c367b073
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 6d486d102440..3987fb04772a 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -143,14 +143,12 @@ let
       toplevel = mcfg.config.system.build.toplevel;
     in
     ''
+      # TODO: prohibit ip spoofing between VMs
       # TODO: handle shared and persisted
       # TODO: repair the nix db (like with regInfo @qemu-vm.nix?)
       # TODO: DO NOT BE STUPID AND GIVE ACCESS TO ALL THE STORE, ie. s_/nix/store_$store_
       # TODO: remove allowShell=1
 
-      # Make the tap device
-      ${pkgs.iproute}/bin/ip tuntap add vm-${name} mode tap
-
       ${pkgs.qemu}/bin/qemu-kvm \
         -name ${name} \
         -nographic \
@@ -272,6 +270,8 @@ in
       unit = name: {
         description = "VM '${name}'";
         script = startVM name;
+        requires = [ "vm-${name}-netdev.service" ];
+        after = [ "vm-${name}-netdev.service" ];
         wantedBy = [ "multi-user.target" ];
       };
       consoleUnit = name: {
@@ -296,9 +296,13 @@ in
       interfaces = mapAttrsToList (name: _: "vm-${name}") cfg.machines;
     };
 
-    # TODO: generate the taps from here?
     networking.interfaces =
-      mapAttrs' (name: _: nameValuePair "vm-${name}" { useDHCP = false; }) cfg.machines //
+      mapAttrs' (name: _: nameValuePair
+        "vm-${name}"
+        { useDHCP = false;
+          virtual = true;
+          virtualType = "tap";
+        }) cfg.machines //
       { ${cfg.bridge} = {
           ip4 = [ cfg.ip4 ];
           ip6 = [ cfg.ip6 ];
