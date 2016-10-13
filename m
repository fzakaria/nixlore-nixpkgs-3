From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/26] keystone: adminToken as cfg variable
Date: Thu, 13 Oct 2016 20:29:46 +0000
Message-ID: <19529.patch.82ea46f0cff8@nixpkgs.nixlore.dev>
In-Reply-To: <19529@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529/commits/82ea46f0cff8c0249f8728184b74961571ec809f
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/keystone.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
index 2d822aadb2fc..91b73b9ea895 100644
--- a/nixos/modules/virtualisation/keystone.nix
+++ b/nixos/modules/virtualisation/keystone.nix
@@ -7,7 +7,7 @@ let
   keystoneConf = pkgs.writeText "keystone.conf" ''
     [DEFAULT]
     # TODO: openssl rand -hex 10
-    admin_token = SuperSecreteKeystoneToken
+    admin_token = ${cfg.adminToken}
     policy_file=${cfg.package}/etc/policy.json
 
     [database]
@@ -88,6 +88,14 @@ in {
       '';
     };
 
+    adminToken = mkOption {
+      type = types.str;
+      default = "mySuperToken";
+      description = ''
+        This is the admin token used to boostrap keystone,
+        ie. to provision first resources.''
+      '';
+    };
   };
 
 
@@ -144,7 +152,7 @@ in {
             done
 
 	    export OS_SERVICE_ENDPOINT=http://localhost:35357/v2.0
-	    export OS_SERVICE_TOKEN=SuperSecreteKeystoneToken
+	    export OS_SERVICE_TOKEN=${cfg.adminToken}
 
 	    # If the tenant service doesn't exist, we consider
 	    # keystone is not initialized
