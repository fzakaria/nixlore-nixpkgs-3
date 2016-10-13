From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/26] openstack: update descriptions
Date: Thu, 13 Oct 2016 20:29:50 +0000
Message-ID: <19529.patch.f072149a1300@nixpkgs.nixlore.dev>
In-Reply-To: <19529@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529/commits/f072149a1300c6ef52b7168c7ced876fdb163660
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/glance.nix   | 13 ++++---------
 nixos/modules/virtualisation/keystone.nix | 17 ++++-------------
 nixos/modules/virtualisation/neutron.nix  | 16 +++++++---------
 nixos/modules/virtualisation/nova.nix     |  9 ++++-----
 4 files changed, 19 insertions(+), 36 deletions(-)

diff --git a/nixos/modules/virtualisation/glance.nix b/nixos/modules/virtualisation/glance.nix
index 97ed6305f2a0..1c2753280b06 100644
--- a/nixos/modules/virtualisation/glance.nix
+++ b/nixos/modules/virtualisation/glance.nix
@@ -47,19 +47,14 @@ in {
       '';
     };
 
-    # TODO: s/Nova/Glance/
     enableSingleNode = mkOption {
       default = false;
       type = types.bool;
       description = ''
-        This option enables Nova, also known as OpenStack Compute,
-        a cloud computing system, as a single-machine
-        installation.  That is, all of Nova's components are
-        enabled on this machine, using SQLite as Nova's database.
-        This is useful for evaluating and experimenting with Nova.
-        However, for a real cloud computing environment, you'll
-        want to enable some of Nova's services on other machines,
-        and use a database such as MySQL.
+        This option enables Glance as a single-machine installation.
+        That is, all of Glance's components are enabled on this
+        machine. This is useful for evaluating and experimenting with
+        Glance.
       '';
     };
 
diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
index d6a456773166..5dd40e60b600 100644
--- a/nixos/modules/virtualisation/keystone.nix
+++ b/nixos/modules/virtualisation/keystone.nix
@@ -29,20 +29,10 @@ in {
       '';
     };
 
-    # TODO: s/Nova/Keystone/
-    enableSingleNode = mkOption {
+    enable = mkOption {
       default = false;
       type = types.bool;
-      description = ''
-        This option enables Nova, also known as OpenStack Compute,
-        a cloud computing system, as a single-machine
-        installation.  That is, all of Nova's components are
-        enabled on this machine, using SQLite as Nova's database.
-        This is useful for evaluating and experimenting with Nova.
-        However, for a real cloud computing environment, you'll
-        want to enable some of Nova's services on other machines,
-        and use a database such as MySQL.
-      '';
+      description = "This option enables Keystone.";
     };
 
     databaseConnection = mkOption {
@@ -120,12 +110,13 @@ in {
   };
 
 
-  config = mkIf cfg.enableSingleNode {
+  config = mkIf cfg.enable {
     # Note: when changing the default, make it conditional on
     # ‘system.stateVersion’ to maintain compatibility with existing
     # systems!
     virtualisation.keystone.package = mkDefault pkgs.keystone;
 
+    # TODO: don't enable mysql if dbHost is not localhost
     services.mysql.enable = mkDefault true;
     services.mysql.package = mkDefault pkgs.mysql;
 
diff --git a/nixos/modules/virtualisation/neutron.nix b/nixos/modules/virtualisation/neutron.nix
index c6fc5205d48a..be54b939db3b 100644
--- a/nixos/modules/virtualisation/neutron.nix
+++ b/nixos/modules/virtualisation/neutron.nix
@@ -152,19 +152,17 @@ in {
       '';
     };
 
-    # TODO: s/Nova/Neutron/
     enableSingleNode = mkOption {
       default = false;
       type = types.bool;
       description = ''
-        This option enables Nova, also known as OpenStack Compute,
-        a cloud computing system, as a single-machine
-        installation.  That is, all of Nova's components are
-        enabled on this machine, using SQLite as Nova's database.
-        This is useful for evaluating and experimenting with Nova.
-        However, for a real cloud computing environment, you'll
-        want to enable some of Nova's services on other machines,
-        and use a database such as MySQL.
+          This option enables Neutron, also known as OpenStack Compute,
+          a cloud computing system, as a single-machine
+          installation.  That is, all of Neutron's components are
+          enabled on this machine. This is useful for evaluating and
+          experimenting with Neutron. However, for a real cloud
+          computing environment, you'll want to enable some of
+          Neutron's services on other machines.
       '';
     };
     
diff --git a/nixos/modules/virtualisation/nova.nix b/nixos/modules/virtualisation/nova.nix
index 090fa9d9f665..4235abc30d70 100644
--- a/nixos/modules/virtualisation/nova.nix
+++ b/nixos/modules/virtualisation/nova.nix
@@ -144,11 +144,10 @@ in {
             This option enables Nova, also known as OpenStack Compute,
             a cloud computing system, as a single-machine
             installation.  That is, all of Nova's components are
-            enabled on this machine, using SQLite as Nova's database.
-            This is useful for evaluating and experimenting with Nova.
-            However, for a real cloud computing environment, you'll
-            want to enable some of Nova's services on other machines,
-            and use a database such as MySQL.
+            enabled on this machine. This is useful for evaluating and
+            experimenting with Nova. However, for a real cloud
+            computing environment, you'll want to enable some of
+            Nova's services on other machines.
           '';
       };
 
