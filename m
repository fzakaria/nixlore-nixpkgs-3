From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/55] vms module: add ip address to guest
Date: Sat, 10 Feb 2018 22:14:58 +0000
Message-ID: <34823.patch.780802b695b6@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/780802b695b6894169fe2a9f9c07946c0ed14b74
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 9d7bc81f223c..6d486d102440 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -125,19 +125,15 @@ let
       };
     };
 
-    networking = {
+    networking = let mcfg = cfg.machines.${name}; in {
       hostName = mkDefault name;
       useDHCP = false;
       defaultGateway = mkDefault cfg.ip4.address;
       defaultGateway6 = mkDefault cfg.ip6.address;
-      /* TODO
-      interfaces.eth0 = {
-        ip4.address = cfg.${name}.ip4;
-        ip4.prefixLength = cfg.ip4.prefixLength;
-        ip6.address = cfg.${name}.ip6;
-        ip6.prefixLength = cfg.ip6.prefixLength;
+      interfaces.enp0s4 = {
+        ip4 = [ { address = mcfg.ip4; prefixLength = cfg.ip4.prefixLength; } ];
+        ip6 = [ { address = mcfg.ip6; prefixLength = cfg.ip6.prefixLength; } ];
       };
-      */
     };
   };
 
@@ -296,14 +292,14 @@ in
       mapAttrs' (name: _: nameValuePair "vm-${name}" (unit name)) cfg.machines //
       mapAttrs' (name: _: nameValuePair "vm-${name}-console" (consoleUnit name)) cfg.machines;
 
-    networking.bridges."${cfg.bridge}" = {
+    networking.bridges.${cfg.bridge} = {
       interfaces = mapAttrsToList (name: _: "vm-${name}") cfg.machines;
     };
 
     # TODO: generate the taps from here?
     networking.interfaces =
       mapAttrs' (name: _: nameValuePair "vm-${name}" { useDHCP = false; }) cfg.machines //
-      { "${cfg.bridge}" = {
+      { ${cfg.bridge} = {
           ip4 = [ cfg.ip4 ];
           ip6 = [ cfg.ip6 ];
         };
