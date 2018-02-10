From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/55] vms module: use systemd instead of sudo
Date: Sat, 10 Feb 2018 22:15:07 +0000
Message-ID: <34823.patch.5b35dbdaade8@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/5b35dbdaade874fa191abd836aec43722c1cbb4a
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 7faadaa7d206..bde28bba69c8 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -7,7 +7,6 @@ let
 
   system = config.nixpkgs.system;
 
-  # TODO: replace calls to sudo by User=
   machineOpts = { name, config, ... }: {
     options = {
       # TODO: allow leaving these field unset and auto-fill it with a valid value
@@ -154,10 +153,7 @@ let
     in
     # TODO: repair the nix db (like with regInfo @qemu-vm.nix?)
     concatStringsSep " " (
-      [ # Drop priviledges
-        ''${pkgs.sudo}/bin/sudo''
-        ''-u "vm-${name}"''
-        # Generic configuration
+      [ # Generic configuration
         ''${pkgs.qemu}/bin/qemu-kvm''
         ''-name ${name}''
         ''-m ${toString mcfg.memorySize}''
@@ -314,19 +310,27 @@ in
         requires = [ "vm-${name}-netdev.service" ];
         after = [ "vm-${name}-netdev.service" ];
         wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          User = "vm-${name}";
+          Group = "vm-${name}";
+          PermissionsStartOnly = "true";
+        };
       };
       consoleUnit = name: {
         description = "Console for VM '${name}'";
         script =
           ''
-            exec ${pkgs.sudo}/bin/sudo -u "vm-${name}" \
-              ${pkgs.socat}/bin/socat \
+            exec ${pkgs.socat}/bin/socat \
                 PTY,link="${cfg.consolePath}/${name}/screen" \
                 "${cfg.consolePath}/${name}/socket.unix"
           '';
         partOf = [ "vm-${name}.service" ];
         after = [ "vm-${name}.service" ];
         wantedBy = [ "vm-${name}.service" ];
+        serviceConfig = {
+          User = "vm-${name}";
+          Group = "vm-${name}";
+        };
       };
     in
   mkIf (cfg.machines != {}) {
