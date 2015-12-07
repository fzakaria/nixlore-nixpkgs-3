From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: simplify modules/tasks/networking-* expressions by removing all the copy-paste
Date: Mon, 07 Dec 2015 16:08:06 +0000
Message-ID: <11529.patch.df8987375eec@nixpkgs.nixlore.dev>
In-Reply-To: <11529@nixpkgs.nixlore.dev>
References: <11529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11529/commits/df8987375eec5b20c6cdd09e27d8f7865b553b3b
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tasks/network-interfaces-scripted.nix     |  16 +-
 .../tasks/network-interfaces-systemd.nix      |  15 +-
 nixos/modules/tasks/network-interfaces.nix    | 178 ++++++++++--------
 3 files changed, 102 insertions(+), 107 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 1f424f84c6e0..6acf90419c50 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -6,6 +6,7 @@ with lib;
 let
 
   cfg = config.networking;
+
   interfaces = attrValues cfg.interfaces;
   hasVirtuals = any (i: i.virtual) interfaces;
 
@@ -19,16 +20,6 @@ let
   subsystemDevice = interface:
     "sys-subsystem-net-devices-${escapeSystemdPath interface}.device";
 
-  interfaceIps = i:
-    i.ip4 ++ optionals cfg.enableIPv6 i.ip6
-    ++ optional (i.ipAddress != null) {
-      address = i.ipAddress;
-      prefixLength = i.prefixLength;
-    } ++ optional (cfg.enableIPv6 && i.ipv6Address != null) {
-      address = i.ipv6Address;
-      prefixLength = i.ipv6PrefixLength;
-    };
-
   destroyBond = i: ''
     while true; do
       UPDATED=1
@@ -162,9 +153,6 @@ let
         # has appeared, and it's stopped when the interface
         # disappears.
         configureAddrs = i:
-          let
-            ips = interfaceIps i;
-          in
           nameValuePair "network-addresses-${i.name}"
           { description = "Address configuration of ${i.name}";
             wantedBy = [
@@ -193,7 +181,7 @@ let
 
                 mkdir -p $(dirname "$state")
 
-              '' + flip concatMapStrings (ips) (ip:
+              '' + flip concatMapStrings i.ips (ip:
                 let
                   address = "${ip.address}/${toString ip.prefixLength}";
                 in
diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index a365a01bfb1e..c8132f6c836e 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -6,17 +6,8 @@ with lib;
 let
 
   cfg = config.networking;
-  interfaces = attrValues cfg.interfaces;
 
-  interfaceIps = i:
-    i.ip4 ++ optionals cfg.enableIPv6 i.ip6
-    ++ optional (i.ipAddress != null) {
-      address = i.ipAddress;
-      prefixLength = i.prefixLength;
-    } ++ optional (cfg.enableIPv6 && i.ipv6Address != null) {
-      address = i.ipv6Address;
-      prefixLength = i.ipv6PrefixLength;
-    };
+  interfaces = attrValues cfg.interfaces;
 
   dhcpStr = useDHCP: if useDHCP == true || useDHCP == null then "both" else "none";
 
@@ -92,8 +83,8 @@ in
         networks."40-${i.name}" = mkMerge [ (genericNetwork mkDefault) {
           name = mkDefault i.name;
           DHCP = mkForce (dhcpStr
-            (if i.useDHCP != null then i.useDHCP else cfg.useDHCP && interfaceIps i == [ ]));
-          address = flip map (interfaceIps i)
+            (if i.useDHCP != null then i.useDHCP else cfg.useDHCP && i.ips == [ ]));
+          address = flip map i.ips
             (ip: "${ip.address}/${toString ip.prefixLength}");
         } ];
       })))
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index b7e85e402aa9..9240467bdf70 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, utils, stdenv, ... }:
+{ config, options, lib, pkgs, utils, stdenv, ... }:
 
 with lib;
 with utils;
@@ -6,14 +6,15 @@ with utils;
 let
 
   cfg = config.networking;
+
   interfaces = attrValues cfg.interfaces;
   hasVirtuals = any (i: i.virtual) interfaces;
   hasSits = cfg.sits != { };
   hasBonds = cfg.bonds != { };
 
   slaves = concatMap (i: i.interfaces) (attrValues cfg.bonds)
-    ++ concatMap (i: i.interfaces) (attrValues cfg.bridges)
-    ++ concatMap (i: i.interfaces) (attrValues cfg.vswitches);
+        ++ concatMap (i: i.interfaces) (attrValues cfg.bridges)
+        ++ concatMap (i: i.interfaces) (attrValues cfg.vswitches);
 
   slaveIfs = map (i: cfg.interfaces.${i}) (filter (i: cfg.interfaces ? ${i}) slaves);
 
@@ -95,27 +96,6 @@ let
   subsystemDevice = interface:
     "sys-subsystem-net-devices-${escapeSystemdPath interface}.device";
 
-  addrOpts = v:
-    assert v == 4 || v == 6;
-    { options = {
-        address = mkOption {
-          type = types.str;
-          description = ''
-            IPv${toString v} address of the interface.  Leave empty to configure the
-            interface using DHCP.
-          '';
-        };
-
-        prefixLength = mkOption {
-          type = types.addCheck types.int (n: n >= 0 && n <= (if v == 4 then 32 else 128));
-          description = ''
-            Subnet mask of the interface, specified as the number of
-            bits in the prefix (<literal>${if v == 4 then "24" else "64"}</literal>).
-          '';
-        };
-      };
-    };
-
   gatewayCoerce = address: { inherit address; };
 
   gatewayOpts = { ... }: {
@@ -145,7 +125,59 @@ let
 
   };
 
-  interfaceOpts = { name, ... }: {
+  addrOpts = v: toplevel:
+    assert v == 4 || v == 6;
+    let
+
+      tl = if toplevel then types.nullOr else id;
+
+      address = mkOption {
+        default = null; # This will rightfully fail when !toplevel
+        type = tl types.str;
+        example = if (v == 4)
+          then "10.0.0.1"
+          else "2001:1470:fffd:2098::e006";
+        description = ''
+          IPv${toString v} address of the interface.
+          ${optionalString toplevel
+            "Set to null to configure the interface using ${if v == 4 then "DHCP" else "NDP"}."}
+        '';
+      };
+
+      prefixLength = mkOption {
+        type = tl (types.addCheck types.int
+                                  (n: n >= 0 && n <= (if v == 4 then 32 else 128)));
+        example = if (v == 4)
+          then 24
+          else 64;
+        description = ''
+          Subnet mask of the interface, specified as the number of
+          bits in the prefix (<literal>${if v == 4 then "24" else "64"}</literal>).
+        '';
+      };
+
+    in if toplevel
+       # Use these (appropriately named) options in `networking.interfaces.*`
+       then if (v == 4)
+         # FIXME?: this difference in naming is rather ugly
+         then { ipAddress = address; inherit prefixLength; }
+         else { ipv6Address = address; ipv6PrefixLength = prefixLength; }
+       # Generate a submodule for networking.interfaces.*.{ip4,ip6}
+       else {
+         options = { inherit address prefixLength; };
+
+         # For backward compatibility
+         imports = let warn = { options = { warnings = options.warnings; }; }; in
+           if (v == 4)
+           then [ (mkRenamedOptionModule [ "ipAddress" ] [ "address" ]) warn ]
+           else [ (mkRenamedOptionModule [ "ipv6Address" ] [ "address" ])
+                  (mkRenamedOptionModule [ "ipv6PrefixLength" ] [ "prefixLength" ])
+                  warn
+                ];
+       };
+
+
+  interfaceOpts = { name, config, ... }: {
 
     options = {
 
@@ -159,89 +191,46 @@ let
         type = types.nullOr types.bool;
         default = null;
         description = ''
-          Whether this interface should be configured with dhcp.
+          Whether this interface should be configured with DHCP.
           Null implies the old behavior which depends on whether ip addresses
           are specified or not.
         '';
       };
 
+      } // addrOpts 4 true
+        // addrOpts 6 true // {
+
       ip4 = mkOption {
         default = [ ];
         example = [
           { address = "10.0.0.1"; prefixLength = 16; }
           { address = "192.168.1.1"; prefixLength = 24; }
         ];
-        type = with types; listOf (submodule (addrOpts 4));
+        type = with types; listOf (submodule (addrOpts 4 false));
         description = ''
           List of IPv4 addresses that will be statically assigned to the interface.
         '';
       };
 
       ip6 = mkOption {
+        type = with types; listOf (submodule (addrOpts 6 false));
         default = [ ];
         example = [
           { address = "fdfd:b3f0:482::1"; prefixLength = 48; }
           { address = "2001:1470:fffd:2098::e006"; prefixLength = 64; }
         ];
-        type = with types; listOf (submodule (addrOpts 6));
         description = ''
           List of IPv6 addresses that will be statically assigned to the interface.
         '';
       };
 
-      ipAddress = mkOption {
-        default = null;
-        example = "10.0.0.1";
-        type = types.nullOr types.str;
-        description = ''
-          IP address of the interface.  Leave empty to configure the
-          interface using DHCP.
-        '';
-      };
-
-      prefixLength = mkOption {
-        default = null;
-        example = 24;
-        type = types.nullOr types.int;
-        description = ''
-          Subnet mask of the interface, specified as the number of
-          bits in the prefix (<literal>24</literal>).
-        '';
-      };
-
-      subnetMask = mkOption {
-        default = null;
-        description = ''
-          Defunct, supply the prefix length instead.
-        '';
-      };
-
-      ipv6Address = mkOption {
-        default = null;
-        example = "2001:1470:fffd:2098::e006";
-        type = types.nullOr types.str;
-        description = ''
-          IPv6 address of the interface.  Leave empty to configure the
-          interface using NDP.
-        '';
-      };
-
-      ipv6PrefixLength = mkOption {
-        default = 64;
-        example = 64;
-        type = types.int;
-        description = ''
-          Subnet mask of the interface, specified as the number of
-          bits in the prefix (<literal>64</literal>).
-        '';
-      };
-
       macAddress = mkOption {
         default = null;
         example = "00:11:22:33:44:55";
         type = types.nullOr (types.str);
         description = ''
-          MAC address of the interface. Leave empty to use the default.
+          MAC address of the interface.
+          Set to null to use the default.
         '';
       };
 
@@ -250,7 +239,8 @@ let
         example = 9000;
         type = types.nullOr types.int;
         description = ''
-          MTU size for packets leaving the interface. Leave empty to use the default.
+          MTU size for packets leaving the interface.
+          Set to null to use the default.
         '';
       };
 
@@ -299,10 +289,34 @@ let
         '';
       };
 
+      subnetMask = mkOption {
+        default = null;
+        internal = true;
+      };
+
+      ips = mkOption {
+        internal = true;
+      };
+
     };
 
     config = {
+
       name = mkDefault name;
+
+      ips = config.ip4
+         ++ optionals cfg.enableIPv6 config.ip6
+         ++ optional (config.ipAddress != null)
+           {
+             address = config.ipAddress;
+             prefixLength = config.prefixLength;
+           }
+         ++ optional (cfg.enableIPv6 && config.ipv6Address != null)
+           {
+             address = config.ipv6Address;
+             prefixLength = config.ipv6PrefixLength;
+           };
+
     };
 
   };
@@ -321,10 +335,10 @@ in
 
     networking.hostName = mkOption {
       default = "nixos";
-      type = types.str;
+      type = types.nullOr types.str;
       description = ''
-        The name of the machine.  Leave it empty if you want to obtain
-        it from a DHCP server (if using DHCP).
+        The name of the machine.
+        Leave empty if you want to obtain it from a DHCP server (if using DHCP).
       '';
     };
 
@@ -935,7 +949,7 @@ in
           The name of networking.interfaces."${i.name}" is too long, it needs to be less than 16 characters.
         '';
       })) ++ (flip map slaveIfs (i: {
-        assertion = i.ip4 == [ ] && i.ipAddress == null && i.ip6 == [ ] && i.ipv6Address == null;
+        assertion = i.ips == [ ];
         message = ''
           The networking.interfaces."${i.name}" must not have any defined ips when it is a slave.
         '';
@@ -946,6 +960,8 @@ in
         }
       ];
 
+    warnings = concatMap (i: concatMap (ip: ip.warnings or []) i.ips) interfaces;
+
     boot.kernelModules = [ ]
       ++ optional cfg.enableIPv6 "ipv6"
       ++ optional hasVirtuals "tun"
