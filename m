From: "Christian Kauhaus" <kc@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] Firewall: accept intra-RG traffic
Date: Tue, 26 Apr 2016 09:01:19 +0000
Message-ID: <14995.patch.62fa4b526840@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/62fa4b526840a226401abc717cbdaacbf48cd07b
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Loads addresses from the network neighbourhood from directory and dumps
a json file to /etc/nixos/addresses_srv. The contents of this json is
loaded into flyingcircus.enc_addresses.srv.

This information is used to generate firewall rules that accept traffic
on ethsrv originalting from nodes in the same RG in the same location.

The NixOS way to accept traffic is to jump to 'nixos-fw-accept'. This
mechanism should be used also everywhere in our own code base to keep
fw counters correct.

Note that this code is currently not meant to cope with bridging, i.e.
'ethsrv' is hard-coded into several places.

Re #19852
---
 .../flyingcircus/manage/src/fc-manage.py      |  8 +++--
 .../modules/flyingcircus/platform/default.nix | 33 +++++++++++++++----
 .../modules/flyingcircus/platform/network.nix | 28 ++++++++++++++--
 3 files changed, 56 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/flyingcircus/manage/src/fc-manage.py b/nixos/modules/flyingcircus/manage/src/fc-manage.py
index 66f3434a1d4e..8615fe2be8eb 100755
--- a/nixos/modules/flyingcircus/manage/src/fc-manage.py
+++ b/nixos/modules/flyingcircus/manage/src/fc-manage.py
@@ -98,11 +98,13 @@ def update_inventory():
         return
     write_json([
         (lambda: directory.lookup_node(enc['name']), 'enc.json'),
-        (lambda: directory.list_users(), 'users.json'),
+        (lambda: directory.list_nodes_addresses(
+            enc['parameters']['location'], 'srv'), 'addresses_srv.json'),
         (lambda: directory.list_permissions(), 'permissions.json'),
-        (lambda: directory.lookup_resourcegroup('admins'), 'admins.json'),
-        (lambda: directory.list_services(), 'services.json'),
         (lambda: directory.list_service_clients(), 'service_clients.json'),
+        (lambda: directory.list_services(), 'services.json'),
+        (lambda: directory.list_users(), 'users.json'),
+        (lambda: directory.lookup_resourcegroup('admins'), 'admins.json'),
     ])
 
 
diff --git a/nixos/modules/flyingcircus/platform/default.nix b/nixos/modules/flyingcircus/platform/default.nix
index b5abd1c59a00..55d24aafeea8 100644
--- a/nixos/modules/flyingcircus/platform/default.nix
+++ b/nixos/modules/flyingcircus/platform/default.nix
@@ -22,17 +22,15 @@ let
     get_json cfg.enc_path
     (get_json /etc/nixos/enc.json {});
 
-  enc_services =(
-    get_json cfg.enc_services_path []);
+  enc_addresses.srv = get_json cfg.enc_addresses_path.srv [];
 
-  enc_service_clients = (
-    get_json cfg.enc_service_clients_path []);
+  enc_services = get_json cfg.enc_services_path [];
 
-  system_state =
-    get_json cfg.system_state_path {};
+  enc_service_clients = get_json cfg.enc_service_clients_path [];
 
-in
+  system_state = get_json cfg.system_state_path {};
 
+in
 {
 
   imports = [
@@ -62,6 +60,27 @@ in
       description = "Where to find the ENC json file.";
     };
 
+    flyingcircus.enc_addresses.srv = mkOption {
+      default = enc_addresses.srv;
+      type = types.listOf types.attrs;
+      description = "List of addresses of machines in the neighbourhood.";
+      example = [ {
+        ip = "2a02:238:f030:1c3::104c/64";
+        mac = "02:00:00:03:11:b1";
+        name = "test03";
+        rg = "test";
+        rg_parent = "";
+        ring = 1;
+        vlan = "srv";
+      } ];
+    };
+
+    flyingcircus.enc_addresses_path.srv = mkOption {
+      default = /etc/nixos/addresses_srv.json;
+      type = types.path;
+      description = "Where to find the address list json file.";
+    };
+
     flyingcircus.system_state = mkOption {
       default = {};
       type = types.attrs;
diff --git a/nixos/modules/flyingcircus/platform/network.nix b/nixos/modules/flyingcircus/platform/network.nix
index a442798e6928..36676770f46e 100644
--- a/nixos/modules/flyingcircus/platform/network.nix
+++ b/nixos/modules/flyingcircus/platform/network.nix
@@ -6,11 +6,16 @@ let
 
   cfg = config.flyingcircus;
 
+  stripNetmask = addr : elemAt (lib.splitString "/" addr) 0;
+
+  # choose the correct iptables version for addr
+  iptables = addr: if is_ip4 addr then "iptables" else "ip6tables";
+
   get_prefix_length = network:
     lib.toInt (elemAt (lib.splitString "/" network) 1);
 
   is_ip4 = address_or_network:
-    length (lib.splitString "." address_or_network) > 1;
+    length (lib.splitString "." address_or_network) == 4;
 
   is_ip6 = address_or_network:
     length (lib.splitString ":" address_or_network) > 1;
@@ -158,7 +163,7 @@ in
 
   };
 
-  config = {
+  config = rec {
 
     services.udev.extraRules = (lib.concatStrings
       (lib.mapAttrsToList (n : vlan : ''
@@ -199,6 +204,8 @@ in
             "gocept.net"]
       else [];
 
+    # data structure for all configured interfaces with their IP addresses:
+    # { ethfe = { ip4 = [ "..." "..." ]; ip6 = [ "..." "..." ]; }; ... }
     networking.interfaces =
       if lib.hasAttrByPath ["parameters" "interfaces"] cfg.enc
       then get_network_configuration cfg.enc.parameters.interfaces
@@ -225,15 +232,30 @@ in
         ''
         else "";
 
+    # firewall configuration: generic options
+
+    # allow srv access for machines in the same RG
     networking.firewall.allowPing = true;
     networking.firewall.rejectPackets = true;
+    networking.firewall.extraCommands =
+      let
+        addrs = map (elem: elem.ip) cfg.enc_addresses.srv;
+        rules = lib.optionalString
+          (lib.hasAttr "ethsrv" networking.interfaces)
+          lib.concatMapStrings (a: ''
+            ${iptables a} -A nixos-fw -i ethsrv -s ${stripNetmask a
+              } -j nixos-fw-accept
+            '')
+            addrs;
+      in "# Accept traffic within the same resource group.\n${rules}";
+
+    # DHCP settings
     networking.useDHCP = true;
     networking.dhcpcd.extraConfig = ''
       # IPv4ll gets in the way if we really do not want
       # an IPv4 address on some interfaces.
       noipv4ll
     '';
-
   };
 
 }
