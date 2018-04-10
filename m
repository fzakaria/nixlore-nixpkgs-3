From: "John Boehr" <john@johnboehr.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/cockroachdb: create service
Date: Tue, 10 Apr 2018 01:48:04 +0000
Message-ID: <38665.patch.3f1dc8337189@nixpkgs.nixlore.dev>
In-Reply-To: <38665@nixpkgs.nixlore.dev>
References: <38665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38665/commits/3f1dc8337189bbf3ff0cd03ba43328fc84d5d704
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                    |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/databases/cockroachdb.nix        | 162 ++++++++++++++++++
 nixos/tests/cockroachdb.nix                   |  24 +++
 4 files changed, 189 insertions(+)
 create mode 100644 nixos/modules/services/databases/cockroachdb.nix
 create mode 100644 nixos/tests/cockroachdb.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 3594f57595c7..9808aabe2801 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -306,6 +306,7 @@
       monero = 287;
       ceph = 288;
       duplicati = 289;
+      cockroachdb = 290;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -580,6 +581,7 @@
       monero = 287;
       ceph = 288;
       duplicati = 289;
+      cockroachdb = 290;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 63e463370d1f..73809d659295 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -192,6 +192,7 @@
   ./services/databases/4store-endpoint.nix
   ./services/databases/4store.nix
   ./services/databases/clickhouse.nix
+  ./services/databases/cockroachdb.nix
   ./services/databases/couchdb.nix
   ./services/databases/firebird.nix
   ./services/databases/hbase.nix
diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
new file mode 100644
index 000000000000..9d998099acba
--- /dev/null
+++ b/nixos/modules/services/databases/cockroachdb.nix
@@ -0,0 +1,162 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.cockroachdb;
+
+  cockroachdb = cfg.package;
+
+in
+
+{
+
+  ###### interface
+
+  options = {
+
+    services.cockroachdb = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "
+          Whether to enable the CockroachDB server.
+        ";
+      };
+
+      package = mkOption {
+        type = types.package;
+        example = literalExample "pkgs.cockroachdb";
+        description = "
+          Which CockroachDB derivation to use.
+        ";
+      };
+
+      cache = mkOption {
+        type = types.str;
+        default = "25%";
+        description = "The total size for caches. This can be a percentage or any bytes-based unit.";
+      };
+
+      certsDir = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        description = "The path to the certificate directory.";
+      };
+
+      httpHost = mkOption {
+        type = types.str;
+        default = "localhost";
+        description = "The host to bind to for Admin UI HTTP requests.";
+      };
+
+      httpPort = mkOption {
+        type = types.int;
+        default = 8080;
+        description = "The port to bind to for Admin UI HTTP requests.";
+      };
+
+      host = mkOption {
+        type = types.nullOr types.str;
+        default = "localhost";
+        description = "The hostname or IP address to listen on for intra-cluster and client communication.";
+      };
+
+      insecure = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Run in insecure mode.";
+      };
+
+      join = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = "The addresses for connecting the node to a cluster.";
+      };
+
+      maxSqlMemory = mkOption {
+        type = types.str;
+        default = "25%";
+        description =
+          ''
+            The maximum in-memory storage capacity available to store temporary data for SQL queries.
+            This can be a percentage or any bytes-based unit.
+          '';
+      };
+
+      port = mkOption {
+        type = types.int;
+        default = 26257;
+        description = "The port to bind to for internal and client communication.";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "cockroachdb";
+        description = "User account under which CockroachDB runs";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "cockroachdb";
+        description = "User account under which CockroachDB runs";
+      };
+
+      dataDir = mkOption {
+        type = types.path;
+        default = "/var/lib/cockroachdb";
+        example = "/var/lib/cockroachdb";
+        description = "Location where MySQL stores its table files";
+      };
+    };
+
+  };
+
+
+  ###### implementation
+
+  config = mkIf config.services.cockroachdb.enable {
+
+    users.extraUsers.cockroachdb = {
+      description = "CockroachDB server user";
+      group = "cockroachdb";
+      uid = config.ids.uids.cockroachdb;
+    };
+
+    users.extraGroups.cockroachdb.gid = config.ids.gids.cockroachdb;
+
+    environment.systemPackages = [ cockroachdb ];
+
+    systemd.services.cockroachdb =
+      { description = "CockroachDB Server";
+
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+
+        unitConfig.RequiresMountsFor = "${cfg.dataDir}";
+
+        preStart =
+          ''
+            if ! test -e ${cfg.dataDir}; then
+                mkdir -m 0700 -p ${cfg.dataDir}
+                chown -R ${cfg.user} ${cfg.dataDir}
+            fi
+          '';
+
+        serviceConfig =
+          { ExecStart = "${cockroachdb}/bin/cockroach start --logtostderr --cache=${cfg.cache} "
+                      + "--http-host=${cfg.httpHost} --http-port=${toString cfg.httpPort} "
+                      + "--max-sql-memory=${cfg.maxSqlMemory} --port=${toString cfg.port} "
+                      + (optionalString (!isNull cfg.host) "--host=${cfg.host} ")
+                      + (optionalString (!isNull cfg.join) "--join=${cfg.join} ")
+                      + (if cfg.insecure then "--insecure " else "--certs-dir=${cfg.certsDir} ")
+                      + "--store=${cfg.dataDir} ";
+            User = cfg.user;
+            PermissionsStartOnly = true;
+          };
+      };
+  };
+
+}
diff --git a/nixos/tests/cockroachdb.nix b/nixos/tests/cockroachdb.nix
new file mode 100644
index 000000000000..6af61e110160
--- /dev/null
+++ b/nixos/tests/cockroachdb.nix
@@ -0,0 +1,24 @@
+import ./make-test.nix ({ pkgs, ...} : {
+  name = "cockroachdb";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ ];
+  };
+
+  nodes = {
+    master =
+      { pkgs, config, ... }:
+
+      {
+        services.cockroachdb.enable = true;
+        services.cockroachdb.package = pkgs.cockroachdb;
+      };
+  };
+
+  testScript = ''
+    startAll;
+
+    $master->waitForUnit("cockroachdb");
+    $master->sleep(10); # Hopefully this is long enough!!
+    $master->succeed("cockroach sql --insecure -e 'SHOW ALL CLUSTER SETTINGS'");
+  '';
+})
