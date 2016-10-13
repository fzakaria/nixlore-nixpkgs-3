From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] openstack: changes according to the spinus's review
Date: Thu, 13 Oct 2016 20:29:56 +0000
Message-ID: <19529.patch.ac110a1b6a34@nixpkgs.nixlore.dev>
In-Reply-To: <19529@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529/commits/ac110a1b6a347cc8c2dbc223b4edb089c729e9f3
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix             |  1 -
 nixos/modules/misc/ids.nix                |  8 ++++++
 nixos/modules/virtualisation/glance.nix   | 14 ++++++---
 nixos/modules/virtualisation/keystone.nix | 19 ++++++------
 nixos/modules/virtualisation/neutron.nix  | 33 +++++++++++++--------
 nixos/modules/virtualisation/nova.nix     | 35 +++++++++--------------
 6 files changed, 63 insertions(+), 47 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 6f26cdfb3d7e..85e9a4cd2bd2 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -42,7 +42,6 @@ pkgs.vmTools.runInLinuxVM (
           mv closure xchg/
         '';
       buildInputs = [ pkgs.utillinux pkgs.perl pkgs.e2fsprogs pkgs.parted ];
-      allowSubstitutes = false;
       preferLocalBuild = true;
       exportReferencesGraph =
         [ "closure" config.system.build.toplevel ];
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index e005c0465042..41f730c90646 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -275,6 +275,10 @@
       prometheus = 255;
       telegraf = 256;
       gitlab-runner = 257;
+      glance = 258;
+      keystone = 259;
+      neutron = 260;
+      nova = 261;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -520,6 +524,10 @@
       prometheus = 255;
       #telegraf = 256; # unused
       gitlab-runner = 257;
+      glance = 258;
+      keystone = 259;
+      neutron = 260;
+      nova = 261;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/virtualisation/glance.nix b/nixos/modules/virtualisation/glance.nix
index f604164745c9..2e122a7977fb 100644
--- a/nixos/modules/virtualisation/glance.nix
+++ b/nixos/modules/virtualisation/glance.nix
@@ -51,10 +51,11 @@ in {
       default = false;
       type = types.bool;
       description = ''
-        This option enables Glance as a single-machine installation.
-        That is, all of Glance's components are enabled on this
-        machine. This is useful for evaluating and experimenting with
-        Glance.
+        This option enables Glance as a single-machine
+        installation. That is, all of Glance's components are
+        enabled on this machine. This is useful for evaluating and
+        experimenting with Glance. Note we are currently not
+        providing any configurations for a multi-node setup.
       '';
     };
 
@@ -119,14 +120,18 @@ in {
     users.extraUsers = [{
       name = "glance";
       group = "glance";
+      uid = config.ids.gids.glance;
+
     }];
     users.extraGroups = [{
       name = "glance";
+      gid = config.ids.gids.glance;
     }];
 
     systemd.services.glance-registry = {
       description = "OpenStack Glance Registry Daemon";
       after = [ "mysql.service" "network.target"];
+      requires = [ "mysql.service" "network.target"];
       path = [ cfg.package pkgs.mysql pkgs.curl pkgs.pythonPackages.keystoneclient pkgs.gawk ];
       wantedBy = [ "multi-user.target" ];
       preStart = ''
@@ -185,6 +190,7 @@ in {
     systemd.services.glance-api = {
       description = "OpenStack Glance API Daemon";
       after = [ "glance-registry.service" "rabbitmq.service" "mysql.service" "network.target"];
+      requires = [ "glance-registry.service" "rabbitmq.service" "mysql.service" "network.target"]; 
       path = [ cfg.package pkgs.mysql ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
index a05d28776718..9464f8b909bc 100644
--- a/nixos/modules/virtualisation/keystone.nix
+++ b/nixos/modules/virtualisation/keystone.nix
@@ -31,7 +31,7 @@ in {
     enable = mkOption {
       default = false;
       type = types.bool;
-      description = "This option enables Keystone.";
+      description = "Enable Keystone, the OpenStack Identity Service";
     };
 
     extraConfig = mkOption {
@@ -47,6 +47,7 @@ in {
       type = types.str;
       default = "localhost";
       description = ''
+        The address of the public identity endpoint.
       '';
     };
 
@@ -76,7 +77,8 @@ in {
       default = "mySuperToken";
       description = ''
         This is the admin token used to boostrap keystone,
-        ie. to provision first resources.'';
+        ie. to provision first resources.
+      '';
     };
 
     dbHost = mkOption {
@@ -99,10 +101,8 @@ in {
       description = "The mysql password to the respective dbUser.";
       example = "keystone";
     };
-
   };
 
-
   config = mkIf cfg.enable {
     # Note: when changing the default, make it conditional on
     # ‘system.stateVersion’ to maintain compatibility with existing
@@ -116,23 +116,25 @@ in {
     users.extraUsers = [{
       name = "keystone";
       group = "keystone";
+      uid = config.ids.uids.keystone;
     }];
     users.extraGroups = [{
       name = "keystone";
+      gid = config.ids.gids.keystone;
     }];
 
     systemd.services.keystone-all = {
         description = "OpenStack Keystone Daemon";
         after = [ "mysql.service" "network.target"];
+        requires = [ "mysql.service" "network.target"];
         path = [ cfg.package pkgs.mysql pkgs.curl pkgs.pythonPackages.keystoneclient pkgs.gawk ];
         wantedBy = [ "multi-user.target" ];
         preStart = ''
           mkdir -m 755 -p /var/lib/keystone
 
-          # TODO: move out of here
-          mysql -u root -N -e "create database ${cfg.dbName};" || true
-          mysql -u root -N -e "GRANT ALL PRIVILEGES ON ${cfg.dbName}.* TO '${cfg.dbUser}'@'${cfg.dbHost}' IDENTIFIED BY '${cfg.dbPassword}';"
-          mysql -u root -N -e "GRANT ALL PRIVILEGES ON ${cfg.dbName}.* TO '${cfg.dbUser}'@'%' IDENTIFIED BY '${cfg.dbPassword}';"
+          mysql -h ${cfg.dbHost} -u root -N -e "create database ${cfg.dbName};" || true
+          mysql -h ${cfg.dbHost} -u root -N -e "GRANT ALL PRIVILEGES ON ${cfg.dbName}.* TO '${cfg.dbUser}'@'${cfg.dbHost}' IDENTIFIED BY '${cfg.dbPassword}';"
+          mysql -h ${cfg.dbHost} -u root -N -e "GRANT ALL PRIVILEGES ON ${cfg.dbName}.* TO '${cfg.dbUser}'@'%' IDENTIFIED BY '${cfg.dbPassword}';"
 
           # Initialise the database
           ${cfg.package}/bin/keystone-manage --config-file=${keystoneConf} db_sync
@@ -165,7 +167,6 @@ in {
 	    then
                 keystone tenant-create --name service
                 keystone tenant-create --name ${cfg.keystoneAdminTenant}
-                # TODO: change password
                 keystone user-create --name ${cfg.keystoneAdminUsername} --tenant ${cfg.keystoneAdminTenant} --pass ${cfg.keystoneAdminPassword}
                 keystone role-create --name admin
                 keystone role-create --name Member
diff --git a/nixos/modules/virtualisation/neutron.nix b/nixos/modules/virtualisation/neutron.nix
index 197bb1809bf3..644a31f2603d 100644
--- a/nixos/modules/virtualisation/neutron.nix
+++ b/nixos/modules/virtualisation/neutron.nix
@@ -154,13 +154,11 @@ in {
       default = false;
       type = types.bool;
       description = ''
-          This option enables Neutron, also known as OpenStack Compute,
-          a cloud computing system, as a single-machine
-          installation.  That is, all of Neutron's components are
-          enabled on this machine. This is useful for evaluating and
-          experimenting with Neutron. However, for a real cloud
-          computing environment, you'll want to enable some of
-          Neutron's services on other machines.
+        This option enables Neutron as a single-machine
+        installation. That is, all of Neutron's components are
+        enabled on this machine. This is useful for evaluating and
+        experimenting with Neutron. Note we are currently not
+        providing any configurations for a multi-node setup.
       '';
     };
 
@@ -172,7 +170,12 @@ in {
 
     publicInterface = mkOption {
       default = "eth0";
-      description = "The pysical interface name used by the linuxbridge agent";
+      description = ''
+        The pysical interface name used by the linuxbridge agent. This
+        interface is used by the physical network named "public". See
+        help of neutron net-create option
+        "--provider:physical_network" for more information.
+      '';	
       example = "eth1";
     };
 
@@ -256,24 +259,26 @@ in {
     users.extraUsers = [{
       name = "neutron";
       group = "neutron";
+      uid = config.ids.uids.neutron;
     }];
     users.extraGroups = [{
       name = "neutron";
+      gid = config.ids.gids.neutron;
     }];
 
     systemd.services.neutron-server = {
       description = "OpenStack Neutron Daemon";
       after = [ "rabbitmq.service" "mysql.service" "network.target"];
+      requires = [ "rabbitmq.service" "mysql.service" "network.target"];
       path = [ package_set pkgs.mysql pkgs.curl pkgs.pythonPackages.keystoneclient pkgs.gawk ];
       wantedBy = [ "multi-user.target" ];
       preStart = ''
         mkdir -p /var/lock/neutron /var/lib/neutron
         chown neutron:neutron /var/lock/neutron/ /var/lib/neutron
 
-        # TODO: move out of here
-        mysql -u root -N -e "create database neutron;" || true
-        mysql -u root -N -e "GRANT ALL PRIVILEGES ON neutron.* TO 'neutron'@'${cfg.dbHost}' IDENTIFIED BY '${cfg.dbPassword}';"
-        mysql -u root -N -e "GRANT ALL PRIVILEGES ON neutron.* TO 'neutron'@'%' IDENTIFIED BY '${cfg.dbPassword}';"
+        mysql -h ${cfg.dbHost} -u root -N -e "create database neutron;" || true
+        mysql -h ${cfg.dbHost} -u root -N -e "GRANT ALL PRIVILEGES ON neutron.* TO 'neutron'@'${cfg.dbHost}' IDENTIFIED BY '${cfg.dbPassword}';"
+        mysql -h ${cfg.dbHost} -u root -N -e "GRANT ALL PRIVILEGES ON neutron.* TO 'neutron'@'%' IDENTIFIED BY '${cfg.dbPassword}';"
 
         # Initialise the database
         ${package_set}/bin/neutron-db-manage --config-file ${neutronConf} --config-file ${ml2PluginConf} upgrade head
@@ -320,6 +325,7 @@ in {
     systemd.services.neutron-dhcp-agent = {
       description = "OpenStack Neutron DHCP Agent";
       after = [ "rabbitmq.service" "neutron-server.service" "mysql.service" "network.target"];
+      requires = [ "rabbitmq.service" "neutron-server.service" "mysql.service" "network.target"];
       path = [ utils_env pkgs.coreutils  ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
@@ -332,6 +338,7 @@ in {
     systemd.services.neutron-metadata-agent = {
       description = "OpenStack Neutron Metadata Agent";
       after = [ "rabbitmq.service" "neutron-server.service" "mysql.service" "network.target"];
+      requires = [ "rabbitmq.service" "neutron-server.service" "mysql.service" "network.target"];
       path = [ package_set pkgs.mysql ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
@@ -344,6 +351,7 @@ in {
     systemd.services.neutron-linuxbridge-agent = {
       description = "OpenStack Neutron LinuxBridge Agent";
       after = [ "rabbitmq.service" "neutron-server.service" "mysql.service" "network.target"];
+      requires = [ "rabbitmq.service" "neutron-server.service" "mysql.service" "network.target"];
       path = [ utils_env ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
@@ -356,6 +364,7 @@ in {
     systemd.services.neutron-l3-agent = {
       description = "OpenStack Neutron L3 Agent";
       after = [ "rabbitmq.service" "neutron-server.service" "mysql.service" "network.target"];
+      requires = [ "rabbitmq.service" "neutron-server.service" "mysql.service" "network.target"];
       path = [ utils_env ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
diff --git a/nixos/modules/virtualisation/nova.nix b/nixos/modules/virtualisation/nova.nix
index dbc6dc5ad070..f03113a882b2 100644
--- a/nixos/modules/virtualisation/nova.nix
+++ b/nixos/modules/virtualisation/nova.nix
@@ -141,13 +141,11 @@ in {
         default = false;
         type = types.bool;
         description = ''
-            This option enables Nova, also known as OpenStack Compute,
-            a cloud computing system, as a single-machine
-            installation.  That is, all of Nova's components are
-            enabled on this machine. This is useful for evaluating and
-            experimenting with Nova. However, for a real cloud
-            computing environment, you'll want to enable some of
-            Nova's services on other machines.
+          This option enables Nova as a single-machine
+          installation. That is, all of Nova's components are
+          enabled on this machine. This is useful for evaluating and
+          experimenting with Nova. Note we are currently not
+          providing any configurations for a multi-node setup.
           '';
       };
 
@@ -240,9 +238,12 @@ in {
     users.extraUsers = [{
       name = "nova";
       group = "nova";
+      uid = config.ids.uids.nova;
+
     }];
     users.extraGroups = [{
       name = "nova";
+      gid = config.ids.gids.nova;
     }];
 
     # Nova requires libvirtd and RabbitMQ.
@@ -254,6 +255,7 @@ in {
     systemd.services.nova-api = {
       description = "OpenStack Nova API Daemon";
       after = [ "rabbitmq.service" "mysql.service" "network.target" ];
+      requires = [ "rabbitmq.service" "mysql.service" "network.target" ];
       wantedBy = [ "multi-user.target" ];
       preStart = ''
         mkdir -m 755 -p /var/lib/nova/networks
@@ -312,22 +314,10 @@ in {
       };
     };
 
-    # TODO: it fails to generate CA (probably wrong path)
-    /*systemd.services.nova-cert = {
-      description = "OpenStack Nova Cert Daemon";
-      after = [ "nova-api.service" "rabbitmq.service" "mysql.service" "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      path = with pkgs; [ cfg.package mysql openssl ];
-      serviceConfig = {
-        User = "nova";
-        Group = "nova";
-        ExecStart = "${cfg.package}/bin/nova-cert --config-file=${novaConf}";
-      };
-    };*/
-
     systemd.services.nova-consoleauth = {
       description = "OpenStack Nova ConsoleAuth Daemon";
-      after = [ "nova-api.service" "rabbitmq.service" "mysql.service" "network.target" ];
+      after = [ "nova-api.service" "rabbitmq.service" "mysql.service" "network.target" ];    
+      requires = [ "nova-api.service" "rabbitmq.service" "mysql.service" "network.target" ];
       wantedBy = [ "multi-user.target" ];
       path = [ cfg.package pkgs.mysql pkgs.openssl ];
       serviceConfig = {
@@ -340,6 +330,7 @@ in {
     systemd.services.nova-conductor = {
       description = "OpenStack Nova Conductor Daemon";
       after = [ "nova-api.service" "rabbitmq.service" "mysql.service" "network.target" ];
+      requires = [ "nova-api.service" "rabbitmq.service" "mysql.service" "network.target" ];
       wantedBy = [ "multi-user.target" ];
       path = [ cfg.package pkgs.mysql pkgs.openssl ];
       serviceConfig = {
@@ -352,6 +343,7 @@ in {
     systemd.services.nova-scheduler = {
       description = "OpenStack Nova Scheduler Daemon";
       after = [ "nova-api.service" "rabbitmq.service" "mysql.service" "network.target" ];
+      requires = [ "nova-api.service" "rabbitmq.service" "mysql.service" "network.target" ];
       wantedBy = [ "multi-user.target" ];
       path = [ cfg.package pkgs.mysql pkgs.openssl ];
       serviceConfig = {
@@ -366,6 +358,7 @@ in {
     systemd.services.nova-compute = {
       description = "OpenStack Nova Scheduler Daemon";
       after = [ "rabbitmq.service" "mysql.service" "network.target" ];
+      requires = [ "rabbitmq.service" "mysql.service" "network.target" ];
       wantedBy = [ "multi-user.target" ];
       path = with pkgs; [ cfg.package qemu bridge-utils procps iproute dnsmasq ];
       environment.PYTHONPATH = "${pkgs.pythonPackages.libvirt}/${pkgs.python.sitePackages}";
