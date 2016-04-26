From: "Christian Kauhaus" <kc@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] Introduce own library of commonly used functions
Date: Tue, 26 Apr 2016 09:01:20 +0000
Message-ID: <14995.patch.296f638f68fd@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/296f638f68fd7882fca9632d34e5aaaefb5ba6ad
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently you have import this lib when you need it (see
nixos/modules/flyingcircus/platform/network.nix) for example. In the
future we might figure out a way to pass this lib automatically to all
of our modules.

Re #19852
---
 nixos/modules/flyingcircus/lib/default.nix    | 11 +++
 nixos/modules/flyingcircus/lib/math.nix       | 18 +++++
 nixos/modules/flyingcircus/lib/network.nix    | 18 +++++
 .../modules/flyingcircus/platform/network.nix | 73 +++++++------------
 .../flyingcircus/services/sensu/server.nix    |  2 +-
 5 files changed, 75 insertions(+), 47 deletions(-)
 create mode 100644 nixos/modules/flyingcircus/lib/default.nix
 create mode 100644 nixos/modules/flyingcircus/lib/math.nix
 create mode 100644 nixos/modules/flyingcircus/lib/network.nix

diff --git a/nixos/modules/flyingcircus/lib/default.nix b/nixos/modules/flyingcircus/lib/default.nix
new file mode 100644
index 000000000000..5ee64ee22eb3
--- /dev/null
+++ b/nixos/modules/flyingcircus/lib/default.nix
@@ -0,0 +1,11 @@
+/*
+ * library of local helper functions for use within modules.flyingcircus
+ */
+
+let
+  lib = import <nixpkgs/lib>;
+  network = import ./network.nix { inherit lib; };
+  math = import ./math.nix { inherit lib; };
+in
+  { inherit network math; }
+  // network // math
diff --git a/nixos/modules/flyingcircus/lib/math.nix b/nixos/modules/flyingcircus/lib/math.nix
new file mode 100644
index 000000000000..355a14595952
--- /dev/null
+++ b/nixos/modules/flyingcircus/lib/math.nix
@@ -0,0 +1,18 @@
+/*
+ * generic arithmetic functions not included in Nix core
+ */
+
+{ lib }:
+
+rec {
+  # funny that the modulo function seems not to be defined anywhere
+  mod = x : n : x - (builtins.div x n) * n;
+
+  # convert value [0..15] into a single hex digit
+  hexDigit = x : builtins.elemAt (lib.stringToCharacters "0123456789abcdef") x;
+
+  # convert value [0..255] into two hex digits
+  byteToHex = x : lib.concatStrings [
+    (hexDigit (builtins.div x 16)) (hexDigit (mod x 16))
+  ];
+}
diff --git a/nixos/modules/flyingcircus/lib/network.nix b/nixos/modules/flyingcircus/lib/network.nix
new file mode 100644
index 000000000000..124dbb5cd147
--- /dev/null
+++ b/nixos/modules/flyingcircus/lib/network.nix
@@ -0,0 +1,18 @@
+/*
+ * generic networking functions for use in all of the flyingcircus Nix stuff
+ */
+
+{ lib }:
+
+{
+  stripNetmask = cidr: builtins.elemAt (lib.splitString "/" cidr) 0;
+
+  prefixLength = cidr:
+    lib.toInt (builtins.elemAt (lib.splitString "/" cidr) 1);
+
+  isIp4 = address_or_network:
+    builtins.length (lib.splitString "." address_or_network) == 4;
+
+  isIp6 = address_or_network:
+    builtins.length (lib.splitString ":" address_or_network) > 1;
+}
diff --git a/nixos/modules/flyingcircus/platform/network.nix b/nixos/modules/flyingcircus/platform/network.nix
index 36676770f46e..6e5ad1cba54a 100644
--- a/nixos/modules/flyingcircus/platform/network.nix
+++ b/nixos/modules/flyingcircus/platform/network.nix
@@ -3,28 +3,18 @@
 with builtins;
 
 let
-
   cfg = config.flyingcircus;
 
-  stripNetmask = addr : elemAt (lib.splitString "/" addr) 0;
+  fclib = import ../lib;
 
   # choose the correct iptables version for addr
-  iptables = addr: if is_ip4 addr then "iptables" else "ip6tables";
-
-  get_prefix_length = network:
-    lib.toInt (elemAt (lib.splitString "/" network) 1);
-
-  is_ip4 = address_or_network:
-    length (lib.splitString "." address_or_network) == 4;
-
-  is_ip6 = address_or_network:
-    length (lib.splitString ":" address_or_network) > 1;
+  iptables = addr: if fclib.isIp4 addr then "iptables" else "ip6tables";
 
   _ip_interface_configuration = networks: network:
       map (
         ip_address: {
           address = ip_address;
-          prefixLength = get_prefix_length network;
+          prefixLength = fclib.prefixLength network;
         })
        (getAttr network networks);
 
@@ -35,8 +25,8 @@ let
 
 
   get_interface_ips = networks:
-    { ip4 = get_ip_configuration is_ip4 networks;
-      ip6 = get_ip_configuration is_ip6 networks;
+    { ip4 = get_ip_configuration fclib.isIp4 networks;
+      ip6 = get_ip_configuration fclib.isIp6 networks;
     };
 
   get_interface_configuration = interfaces: interface_name:
@@ -64,7 +54,7 @@ let
        interface = interface_name;
        gateway = getAttr network (getAttr interface_name interfaces).gateways;
        addresses = getAttr network (getAttr interface_name interfaces).networks;
-       family = if (is_ip4 network) then "4" else "6";
+       family = if (fclib.isIp4 network) then "4" else "6";
      }) (attrNames interfaces.${interface_name}.gateways);
 
 
@@ -84,28 +74,30 @@ let
   # address, yet.
   # (Network rules apply for all networks on the segment, even if we do not
   # have an address for it.)
-
-  render_policy_routing_rule = ruleset:
+  policy_routing_rules = ruleset:
     let
-      render_address_rules =
+      address_rules =
         lib.concatMapStrings
-          (address: "ip -${ruleset.family} rule add priority ${toString (ruleset.priority)} from ${address} lookup ${ruleset.interface}")
+          (address: ''
+            ip -${ruleset.family} rule add priority ${toString (ruleset.priority)} from ${address} lookup ${ruleset.interface}
+          '')
           ruleset.addresses;
-      render_gateway_rule =
-        if (length ruleset.addresses) > 0 then
-          "ip -${ruleset.family} route add default via ${ruleset.gateway} table ${ruleset.interface} || true"
-        else
-          "";
+      gateway_rule = lib.optionalString
+        ((length ruleset.addresses) > 0)
+        ''
+          ip -${ruleset.family} route add default via ${ruleset.gateway} table ${ruleset.interface} || true
+        '';
     in
     ''
-    ${render_address_rules}
-    ip -${ruleset.family} rule add priority ${toString (ruleset.priority)} from all to ${ruleset.network} lookup ${ruleset.interface}
-    ${render_gateway_rule}
+      # policy routing rules for ${ruleset.interface}/IPv${ruleset.family}
+      ${address_rules}
+      ip -${ruleset.family} rule add priority ${toString (ruleset.priority)} from all to ${ruleset.network} lookup ${ruleset.interface}
+      ${gateway_rule}
     '';
 
   get_policy_routing = interfaces:
     map
-      render_policy_routing_rule
+      policy_routing_rules
       (lib.concatMap
         (get_policy_routing_for_interface interfaces)
         (attrNames interfaces));
@@ -137,17 +129,6 @@ let
           (get_policy_routing_for_interface interfaces)
           (attrNames interfaces))))).gateway;
 
-  # funny that the modulo function seems not to be defined anywhere
-  mod = x : n : x - (div x n) * n;
-
-  # convert value [0..15] into a single hex digit
-  hexDigit = x : elemAt (lib.stringToCharacters "0123456789abcdef") x;
-
-  # convert value [0..255] into two hex digits
-  byteToHex = x : lib.concatStrings [
-    (hexDigit (div x 16)) (hexDigit (mod x 16))
-  ];
-
 in
 {
 
@@ -168,7 +149,7 @@ in
     services.udev.extraRules = (lib.concatStrings
       (lib.mapAttrsToList (n : vlan : ''
         KERNEL=="eth*", ATTR{address}=="02:00:00:${
-          byteToHex (lib.toInt n)}:??:??", NAME="eth${vlan}"
+          fclib.byteToHex (lib.toInt n)}:??:??", NAME="eth${vlan}"
       '') cfg.static.vlans)
     );
 
@@ -178,13 +159,13 @@ in
       if
         cfg.network.policy_routing.enable &&
         lib.hasAttrByPath ["parameters" "interfaces"] cfg.enc
-      then get_default_gateway is_ip4 cfg.enc.parameters.interfaces
+      then get_default_gateway fclib.isIp4 cfg.enc.parameters.interfaces
       else null;
     networking.defaultGateway6 =
       if
         cfg.network.policy_routing.enable &&
         lib.hasAttrByPath ["parameters" "interfaces"] cfg.enc
-      then get_default_gateway is_ip6 cfg.enc.parameters.interfaces
+      then get_default_gateway fclib.isIp6 cfg.enc.parameters.interfaces
       else null;
 
     # Only set nameserver if there is an enc set.
@@ -205,7 +186,7 @@ in
       else [];
 
     # data structure for all configured interfaces with their IP addresses:
-    # { ethfe = { ip4 = [ "..." "..." ]; ip6 = [ "..." "..." ]; }; ... }
+    # { ethfe = { ... }; ethsrv = { }; ... }
     networking.interfaces =
       if lib.hasAttrByPath ["parameters" "interfaces"] cfg.enc
       then get_network_configuration cfg.enc.parameters.interfaces
@@ -228,7 +209,7 @@ in
           ip -6 rule add priority 32766 lookup main
           ip -6 rule add priority 32767 lookup default
 
-          ${toString (get_policy_routing cfg.enc.parameters.interfaces)}
+          ${lib.concatStrings (get_policy_routing cfg.enc.parameters.interfaces)}
         ''
         else "";
 
@@ -243,7 +224,7 @@ in
         rules = lib.optionalString
           (lib.hasAttr "ethsrv" networking.interfaces)
           lib.concatMapStrings (a: ''
-            ${iptables a} -A nixos-fw -i ethsrv -s ${stripNetmask a
+            ${iptables a} -A nixos-fw -i ethsrv -s ${fclib.stripNetmask a
               } -j nixos-fw-accept
             '')
             addrs;
diff --git a/nixos/modules/flyingcircus/services/sensu/server.nix b/nixos/modules/flyingcircus/services/sensu/server.nix
index bcf1b383a849..9679ef6337fe 100644
--- a/nixos/modules/flyingcircus/services/sensu/server.nix
+++ b/nixos/modules/flyingcircus/services/sensu/server.nix
@@ -100,7 +100,7 @@ in {
     # Sensu Server
 
     networking.firewall.extraCommands = ''
-      iptables -A INPUT -i ethsrv -p tcp --dport 5672 -j ACCEPT
+      ip46tables -A nixos-fw -i ethsrv -p tcp --dport 5672 -j nixos-fw-accept
     '';
 
     users.extraGroups.sensuserver.gid = config.ids.gids.sensuserver;
