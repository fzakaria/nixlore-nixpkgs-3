From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/26] openstack: cfg variables for mysql credentials
Date: Thu, 13 Oct 2016 20:29:48 +0000
Message-ID: <19529.patch.09b2b6935c24@nixpkgs.nixlore.dev>
In-Reply-To: <19529@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529/commits/09b2b6935c24372d5c6ca4ed8a3307ad7faf0214
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/glance.nix   | 18 ++++++++++---
 nixos/modules/virtualisation/keystone.nix | 33 ++++++++++++++++++-----
 nixos/modules/virtualisation/neutron.nix  | 18 ++++++++++---
 nixos/modules/virtualisation/nova.nix     | 18 ++++++++++---
 4 files changed, 72 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/virtualisation/glance.nix b/nixos/modules/virtualisation/glance.nix
index abd0bdb6e430..54c34c71871a 100644
--- a/nixos/modules/virtualisation/glance.nix
+++ b/nixos/modules/virtualisation/glance.nix
@@ -6,7 +6,7 @@ let
   cfg = config.virtualisation.glance;
   commonConf = ''
     [database]
-    connection = mysql://glance:glance@localhost/glance
+    connection = mysql://glance:${cfg.dbPassword}@${cfg.dbHost}/glance
     notification_driver = noop
 
     [keystone_authtoken]
@@ -62,6 +62,18 @@ in {
         and use a database such as MySQL.
       '';
     };
+
+    dbHost = mkOption {
+      default = "localhost";
+      description = "The location of the database server";
+      example = "localhost";
+    };
+
+    dbPassword = mkOption {
+      default = "glance";
+      description = "The mysql password";
+      example = "glance";
+    };
     
     endpointPublic = mkOption {
       type = types.str;
@@ -117,8 +129,8 @@ in {
 
         # TODO: move out of here
         mysql -u root -N -e "create database glance;" || true
-        mysql -u root -N -e "GRANT ALL PRIVILEGES ON glance.* TO 'glance'@'localhost' IDENTIFIED BY 'glance';"
-        mysql -u root -N -e "GRANT ALL PRIVILEGES ON glance.* TO 'glance'@'%' IDENTIFIED BY 'glance';"
+        mysql -u root -N -e "GRANT ALL PRIVILEGES ON glance.* TO 'glance'@'${cfg.dbHost}' IDENTIFIED BY '${cfg.dbPassword}';"
+        mysql -u root -N -e "GRANT ALL PRIVILEGES ON glance.* TO 'glance'@'%' IDENTIFIED BY '${cfg.dbPassword}';"
 
         # Initialise the database
         ${cfg.package}/bin/glance-manage --config-file=${glanceApiConf} --config-file=${glanceRegistryConf} db_sync
diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
index 89bf08e7653c..d6a456773166 100644
--- a/nixos/modules/virtualisation/keystone.nix
+++ b/nixos/modules/virtualisation/keystone.nix
@@ -11,7 +11,7 @@ let
     policy_file=${cfg.package}/etc/policy.json
 
     [database]
-    connection = mysql://keystone:keystone@localhost/keystone
+    connection = mysql://${cfg.dbUser}:${cfg.dbPassword}@${cfg.dbHost}/${cfg.dbName}
 
     [paste_deploy]
     config_file = ${cfg.package}/etc/keystone-paste.ini
@@ -93,9 +93,30 @@ in {
       default = "mySuperToken";
       description = ''
         This is the admin token used to boostrap keystone,
-        ie. to provision first resources.''
-      '';
+        ie. to provision first resources.'';
+    };
+
+    dbHost = mkOption {
+      default = "localhost";
+      description = "The location of the database server.";
+      example = "localhost";
     };
+    dbName = mkOption {
+      default = "keystone";
+      description = "Name of the database that holds the Keystone data.";
+      example = "localhost";
+    };
+    dbUser = mkOption {
+      default = "keystone";
+      description = "The dbUser, read: the username, for the database.";
+      example = "keystone";
+    };
+    dbPassword = mkOption {
+      default = "keystone";
+      description = "The mysql password to the respective dbUser.";
+      example = "keystone";
+    };
+
   };
 
 
@@ -125,9 +146,9 @@ in {
           mkdir -m 755 -p /var/lib/keystone
 
           # TODO: move out of here
-          mysql -u root -N -e "create database keystone;" || true
-          mysql -u root -N -e "GRANT ALL PRIVILEGES ON keystone.* TO 'keystone'@'localhost' IDENTIFIED BY 'keystone';"
-          mysql -u root -N -e "GRANT ALL PRIVILEGES ON keystone.* TO 'keystone'@'%' IDENTIFIED BY 'keystone';"
+          mysql -u root -N -e "create database ${cfg.dbName};" || true
+          mysql -u root -N -e "GRANT ALL PRIVILEGES ON ${cfg.dbName}.* TO '${cfg.dbUser}'@'${cfg.dbHost}' IDENTIFIED BY '${cfg.dbPassword}';"
+          mysql -u root -N -e "GRANT ALL PRIVILEGES ON ${cfg.dbName}.* TO '${cfg.dbUser}'@'%' IDENTIFIED BY '${cfg.dbPassword}';"
 
           # Initialise the database
           ${cfg.package}/bin/keystone-manage --config-file=${keystoneConf} db_sync
diff --git a/nixos/modules/virtualisation/neutron.nix b/nixos/modules/virtualisation/neutron.nix
index 46aba71b8894..6eef6d799846 100644
--- a/nixos/modules/virtualisation/neutron.nix
+++ b/nixos/modules/virtualisation/neutron.nix
@@ -108,7 +108,7 @@ let
     password = asdasd
 
     [database]
-    connection = mysql://neutron:neutron@localhost/neutron
+    connection = mysql://neutron:${cfg.dbPassword}@${cfg.dbHost}/neutron
 
     [oslo_concurrency]
     lock_path = /var/lock/neutron
@@ -168,6 +168,18 @@ in {
       '';
     };
     
+    dbHost = mkOption {
+      default = "localhost";
+      description = "The location of the database server";
+      example = "localhost";
+    };
+
+    dbPassword = mkOption {
+      default = "neutron";
+      description = "The mysql password";
+      example = "neutron";
+    };
+    
     endpointPublic = mkOption {
       type = types.str;
       default = "localhost";
@@ -229,8 +241,8 @@ in {
 
         # TODO: move out of here
         mysql -u root -N -e "create database neutron;" || true
-        mysql -u root -N -e "GRANT ALL PRIVILEGES ON neutron.* TO 'neutron'@'localhost' IDENTIFIED BY 'neutron';"
-        mysql -u root -N -e "GRANT ALL PRIVILEGES ON neutron.* TO 'neutron'@'%' IDENTIFIED BY 'neutron';"
+        mysql -u root -N -e "GRANT ALL PRIVILEGES ON neutron.* TO 'neutron'@'${cfg.dbHost}' IDENTIFIED BY '${cfg.dbPassword}';"
+        mysql -u root -N -e "GRANT ALL PRIVILEGES ON neutron.* TO 'neutron'@'%' IDENTIFIED BY '${cfg.dbPassword}';"
 
         # Initialise the database
         ${package_set}/bin/neutron-db-manage --config-file ${neutronConf} --config-file ${ml2PluginConf} upgrade head
diff --git a/nixos/modules/virtualisation/nova.nix b/nixos/modules/virtualisation/nova.nix
index e6fcc2be328d..5cefe2d24df2 100644
--- a/nixos/modules/virtualisation/nova.nix
+++ b/nixos/modules/virtualisation/nova.nix
@@ -59,7 +59,7 @@ let
     compute_driver = libvirt.LibvirtDriver
 
     [database]
-    connection = mysql://nova:nova@localhost/nova
+    connection = mysql://nova:${cfg.dbPassword}@${cfg.dbHost}/nova
 
     [glance]
     host = localhost
@@ -152,6 +152,18 @@ in {
           '';
       };
 
+      dbHost = mkOption {
+        default = "localhost";
+        description = "The location of the database server";
+        example = "localhost";
+      };
+
+      dbPassword = mkOption {
+        default = "nova";
+        description = "The mysql password";
+        example = "nova";
+      };
+    
       endpointPublic = mkOption {
         type = types.str;
         default = "localhost";
@@ -230,8 +242,8 @@ in {
         chown -R nova:nova /var/lock/nova /var/lib/nova/
 
         ${pkgs.mysql}/bin/mysql -u root -N -e "CREATE DATABASE nova;" || true
-        ${pkgs.mysql}/bin/mysql -u root -N -e "GRANT ALL PRIVILEGES ON nova.* TO 'nova'@'localhost' IDENTIFIED BY 'nova';"
-        ${pkgs.mysql}/bin/mysql -u root -N -e "GRANT ALL PRIVILEGES ON nova.* TO 'nova'@'%' IDENTIFIED BY 'nova';"
+        ${pkgs.mysql}/bin/mysql -u root -N -e "GRANT ALL PRIVILEGES ON nova.* TO 'nova'@'${cfg.dbHost}' IDENTIFIED BY '${cfg.dbPassword}';"
+        ${pkgs.mysql}/bin/mysql -u root -N -e "GRANT ALL PRIVILEGES ON nova.* TO 'nova'@'%' IDENTIFIED BY '${cfg.dbPassword}';"
 
         # Initialise the database
         ${cfg.package}/bin/nova-manage --config-file=${novaConf} db sync
