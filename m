From: "babariviere" <babariviere@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arangodb: Add arangodb as a NixOS service
Date: Tue, 08 May 2018 09:40:49 +0000
Message-ID: <40167.patch.29c020286a90@nixpkgs.nixlore.dev>
In-Reply-To: <40167@nixpkgs.nixlore.dev>
References: <40167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40167/commits/29c020286a90511494705bd8096ff5da0456a82a
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                    |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/databases/arangodb.nix | 63 +++++++++++++++++++
 3 files changed, 66 insertions(+)
 create mode 100644 nixos/modules/services/databases/arangodb.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index cc7d86849824..9a818e942fcc 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -307,6 +307,7 @@
       duplicati = 289;
       monetdb = 290;
       restic = 291;
+      arangodb = 292;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -582,6 +583,7 @@
       duplicati = 289;
       monetdb = 290;
       restic = 291;
+      arangodb = 292;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6c4326046ef8..5b034252adfa 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -191,6 +191,7 @@
   ./services/continuous-integration/jenkins/slave.nix
   ./services/databases/4store-endpoint.nix
   ./services/databases/4store.nix
+  ./services/databases/arangodb.nix
   ./services/databases/clickhouse.nix
   ./services/databases/couchdb.nix
   ./services/databases/firebird.nix
diff --git a/nixos/modules/services/databases/arangodb.nix b/nixos/modules/services/databases/arangodb.nix
new file mode 100644
index 000000000000..ae3e7509fc84
--- /dev/null
+++ b/nixos/modules/services/databases/arangodb.nix
@@ -0,0 +1,63 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.arangodb;
+
+in {
+
+  ###### interface
+
+  options = {
+    services.arangodb = {
+      enable = mkEnableOption "ArangoDB server";
+
+      dataDir = mkOption {
+        type = types.path;
+        default = "/var/db/arangodb";
+        description = "ArangoDB data dir";
+      };
+    };
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+    users.extraUsers.arangodb = {
+      name = "arangodb";
+      uid = config.ids.uids.arangodb;
+      group = "arangodb";
+      description = "ArangoDB server user";
+    };
+
+    users.extraGroups.arangodb.gid = config.ids.gids.arangodb;
+
+    systemd.services.arangodb = {
+      description = "ArangoDB server";
+
+      wantedBy = [ "multi-user.target" ];
+
+      after = [ "network.target" ];
+
+      preStart = ''
+        mkdir -p ${cfg.dataDir}
+        chown -R arangodb:arangodb ${cfg.dataDir}
+        '';
+
+      script = ''
+        exec ${pkgs.arangodb}/bin/arangod \
+            --database.directory ${cfg.dataDir} \
+            --javascript.app-path ${cfg.dataDir} \
+            --log.file ${cfg.dataDir}/arangodb.log \
+            --working-directory ${cfg.dataDir}
+        '';
+
+      serviceConfig = {
+        User = "arangodb";
+        Group = "arangodb";
+        PermissionsStartOnly = true;
+      };
+    };
+  };
+}
