From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] neutron: be able to define plugin packages
Date: Thu, 05 Nov 2015 18:46:52 +0000
Message-ID: <10839.patch.a82f9c849163@nixpkgs.nixlore.dev>
In-Reply-To: <10839@nixpkgs.nixlore.dev>
References: <10839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10839/commits/a82f9c8491636b7af3173bc3fc22ef21db8e5fdd
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/neutron.nix | 39 ++++++++++++++++--------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/virtualisation/neutron.nix b/nixos/modules/virtualisation/neutron.nix
index 4bfd871f75d2..ad94931d808b 100644
--- a/nixos/modules/virtualisation/neutron.nix
+++ b/nixos/modules/virtualisation/neutron.nix
@@ -8,7 +8,7 @@ let
     [DEFAULT]
     # List of directories to load filter definitions from (separated by ',').
     # These directories MUST all be only writeable by root !
-    filters_path=${cfg.package}/etc/neutron/rootwrap.d
+    filters_path=${package_set}/etc/neutron/rootwrap.d
 
     # List of directories to search executables in, in case filters do not
     # explicitely specify a full path (separated by ',')
@@ -60,7 +60,7 @@ let
   '';
   neutronConf = pkgs.writeText "neutron.conf" ''
     [DEFAULT]
-    policy_file=${cfg.package}/etc/neutron/policy.json
+    policy_file=${package_set}/etc/neutron/policy.json
     core_plugin = ml2
     service_plugins =
     auth_strategy = keystone
@@ -81,7 +81,7 @@ let
     nova_admin_password = asdasd
     nova_admin_auth_url = http://localhost:35357/v2.0
 
-    api_paste_config = ${cfg.package}/etc/neutron/api-paste.ini
+    api_paste_config = ${package_set}/etc/neutron/api-paste.ini
 
     [nova]
     region_name = RegionOne
@@ -94,7 +94,7 @@ let
     auth_plugin = password
 
     [agent]
-    root_helper=/var/setuid-wrappers/sudo ${cfg.package}/bin/neutron-rootwrap ${rootwrapConf}
+    root_helper=/var/setuid-wrappers/sudo ${package_set}/bin/neutron-rootwrap ${rootwrapConf}
 
     [keystone_authtoken]
     auth_uri = http://localhost:5000
@@ -117,7 +117,11 @@ let
   '';
   utils_env = pkgs.buildEnv {
     name = "utils";
-    paths = with pkgs; [cfg.package ebtables bridge-utils iproute procps conntrack_tools iputils dnsmasq coreutils iptables ipset ];
+    paths = with pkgs; [package_set ebtables bridge-utils iproute procps conntrack_tools iputils dnsmasq coreutils iptables ipset ];
+  };
+  package_set = pkgs.python.buildEnv.override {
+    extraLibs = [ cfg.package ] ++ cfg.extraPackages;
+    ignoreCollisions = true;
   };
 in {
   options.virtualisation.neutron = {
@@ -129,6 +133,15 @@ in {
       '';
     };
 
+    extraPackages = mkOption {
+      type = types.listOf types.package;
+      example = literalExample "pkgs.snabb-neutron";
+      description = ''
+        List of extra Python packages to be installed in all
+        Neutron services. Useful for adding additional Neutron drivers.
+      '';
+    };
+
     # TODO: s/Nova/Neutron/
     enableSingleNode = mkOption {
       default = false;
@@ -156,7 +169,7 @@ in {
     # See https://wiki.openstack.org/wiki/Rootwrap
     security.sudo.enable = true;
     security.sudo.extraConfig = ''
-      neutron ALL = (root) NOPASSWD: ${cfg.package}/bin/neutron-rootwrap ${rootwrapConf} *
+      neutron ALL = (root) NOPASSWD: ${package_set}/bin/neutron-rootwrap ${rootwrapConf} *
     '';
 
     users.extraUsers = [{
@@ -170,7 +183,7 @@ in {
     systemd.services.neutron-server = {
       description = "OpenStack Neutron Daemon";
       after = [ "rabbitmq.service" "mysql.service" "network.target"];
-      path = [ cfg.package pkgs.mysql ];
+      path = [ package_set pkgs.mysql ];
       wantedBy = [ "multi-user.target" ];
       preStart = ''
         mkdir -p /var/lock/neutron /var/lib/neutron
@@ -182,11 +195,11 @@ in {
         mysql -u root -N -e "GRANT ALL PRIVILEGES ON neutron.* TO 'neutron'@'%' IDENTIFIED BY 'neutron';"
 
         # Initialise the database
-        ${cfg.package}/bin/neutron-db-manage --config-file ${neutronConf} --config-file ${ml2PluginConf} upgrade head
+        ${package_set}/bin/neutron-db-manage --config-file ${neutronConf} --config-file ${ml2PluginConf} upgrade head
       '';
       serviceConfig = {
         TimeoutStartSec = "600"; # 10min for initial db migrations
-        ExecStart = "${cfg.package}/bin/neutron-server --config-file=${neutronConf} --config-file=${ml2PluginConf}";
+        ExecStart = "${package_set}/bin/neutron-server --config-file=${neutronConf} --config-file=${ml2PluginConf}";
       };
     };
 
@@ -198,19 +211,19 @@ in {
       serviceConfig = {
         User = "neutron";
         Group = "neutron";
-        ExecStart = "${cfg.package}/bin/neutron-dhcp-agent --config-file=${neutronConf} --config-file=${ml2PluginConf}";
+        ExecStart = "${package_set}/bin/neutron-dhcp-agent --config-file=${neutronConf} --config-file=${ml2PluginConf}";
       };
     };
 
     systemd.services.neutron-metadata-agent = {
       description = "OpenStack Neutron Metadata Agent";
       after = [ "rabbitmq.service" "neutron-server.service" "mysql.service" "network.target"];
-      path = [ cfg.package pkgs.mysql ];
+      path = [ package_set pkgs.mysql ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         User = "neutron";
         Group = "neutron";
-        ExecStart = "${cfg.package}/bin/neutron-metadata-agent --config-file=${neutronConf} --config-file=${ml2PluginConf}";
+        ExecStart = "${package_set}/bin/neutron-metadata-agent --config-file=${neutronConf} --config-file=${ml2PluginConf}";
       };
     };
 
@@ -222,7 +235,7 @@ in {
       serviceConfig = {
         User = "neutron";
         Group = "neutron";
-        ExecStart = "${cfg.package}/bin/neutron-linuxbridge-agent --config-file=${neutronConf} --config-file=${ml2PluginConf}";
+        ExecStart = "${package_set}/bin/neutron-linuxbridge-agent --config-file=${neutronConf} --config-file=${ml2PluginConf}";
       };
     };
 
