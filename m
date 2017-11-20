From: "James Earl Douglas" <james@earldouglas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arangodb: Add a NixOS service
Date: Mon, 20 Nov 2017 23:14:03 +0000
Message-ID: <31880.patch.cb46b2eacdf6@nixpkgs.nixlore.dev>
In-Reply-To: <31880@nixpkgs.nixlore.dev>
References: <31880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31880/commits/cb46b2eacdf6b16522358cdd059b6434084d2510
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                    |  2 +
 nixos/modules/services/databases/arangodb.nix | 69 +++++++++++++++++++
 2 files changed, 71 insertions(+)
 create mode 100644 nixos/modules/services/databases/arangodb.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 7d0cbf6aad02..8a49e712c7a6 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -300,6 +300,7 @@
       kanboard = 281;
       pykms = 282;
       kodi = 283;
+      arangodb = 284;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -568,6 +569,7 @@
       kanboard = 281;
       pykms = 282;
       kodi = 283;
+      arangodb = 284;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/services/databases/arangodb.nix b/nixos/modules/services/databases/arangodb.nix
new file mode 100644
index 000000000000..b0f8cc6d2360
--- /dev/null
+++ b/nixos/modules/services/databases/arangodb.nix
@@ -0,0 +1,69 @@
+{ config, lib, pkgs, ... }:
+let
+  cfg = config.services.arangodb;
+  stateDir = "/var/lib/arango";
+in
+with lib;
+{
+
+  ###### interface
+
+  options = {
+
+    services.arangodb = {
+
+      enable = mkOption {
+        default = false;
+        description = "Whether to enable ArangoDB database server.";
+      };
+
+    };
+
+  };
+
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+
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
+        mkdir -p ${stateDir}
+        chown arangodb:arangodb ${stateDir}
+      '';
+
+      script = ''
+        exec ${pkgs.arangodb}/bin/arangod     \
+          --database.directory ${stateDir}    \
+          --javascript.app-path ${stateDir}   \
+          --log.file ${stateDir}/arangodb.log \
+          --working-directory ${stateDir}     \
+          --cluster.password root             \
+          > ${stateDir}/arangodb.stdout 2>&1
+      '';
+
+      serviceConfig = {
+        User = "arangodb";
+        Group = "arangodb";
+        PermissionsStartOnly = true;
+      };
+    };
+
+  };
+
+}
