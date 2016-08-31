From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/59] mysql tests: move to module
Date: Wed, 31 Aug 2016 05:14:10 +0000
Message-ID: <18142.patch.0a12c9d7e54a@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/0a12c9d7e54a73f31bfc5e0515cc0ddb4d4a04b1
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mysql.nix    |  4 ++
 .../databases/tests/mysql-replication.nix     | 66 +++++++++++++++++++
 .../services/databases/tests/mysql.nix        | 25 +++++++
 .../services/databases/tests/testdb.sql       | 10 +++
 nixos/release.nix                             |  2 -
 nixos/tests/mysql-replication.nix             | 66 -------------------
 nixos/tests/mysql.nix                         | 25 -------
 nixos/tests/testdb.sql                        | 10 ---
 8 files changed, 105 insertions(+), 103 deletions(-)
 create mode 100644 nixos/modules/services/databases/tests/mysql-replication.nix
 create mode 100644 nixos/modules/services/databases/tests/mysql.nix
 create mode 100644 nixos/modules/services/databases/tests/testdb.sql
 delete mode 100644 nixos/tests/mysql-replication.nix
 delete mode 100644 nixos/tests/mysql.nix
 delete mode 100644 nixos/tests/testdb.sql

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index 1180531248f9..3a35473ae6e7 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -294,4 +294,8 @@ in
 
   };
 
+  meta.tests = {
+    mysql = ./tests/mysql.nix;
+    mysqlReplication = ./tests/mysql-replication.nix;
+  };
 }
diff --git a/nixos/modules/services/databases/tests/mysql-replication.nix b/nixos/modules/services/databases/tests/mysql-replication.nix
new file mode 100644
index 000000000000..cd4c34d6d946
--- /dev/null
+++ b/nixos/modules/services/databases/tests/mysql-replication.nix
@@ -0,0 +1,66 @@
+{ pkgs, ...} :
+
+let
+  replicateUser = "replicate";
+  replicatePassword = "secret";
+in
+
+{
+  name = "mysql-replication";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ eelco chaoflow shlevy ];
+  };
+
+  nodes = {
+    master =
+      { pkgs, config, ... }:
+
+      {
+        services.mysql.enable = true;
+        services.mysql.package = pkgs.mysql;
+        services.mysql.replication.role = "master";
+        services.mysql.replication.slaveHost = "%";
+        services.mysql.replication.masterUser = replicateUser;
+        services.mysql.replication.masterPassword = replicatePassword;
+        services.mysql.initialDatabases = [ { name = "testdb"; schema = ./testdb.sql; } ];
+        networking.firewall.allowedTCPPorts = [ 3306 ];
+      };
+
+    slave1 =
+      { pkgs, config, nodes, ... }:
+
+      {
+        services.mysql.enable = true;
+        services.mysql.package = pkgs.mysql;
+        services.mysql.replication.role = "slave";
+        services.mysql.replication.serverId = 2;
+        services.mysql.replication.masterHost = nodes.master.config.networking.hostName;
+        services.mysql.replication.masterUser = replicateUser;
+        services.mysql.replication.masterPassword = replicatePassword;
+      };
+
+    slave2 =
+      { pkgs, config, nodes, ... }:
+
+      {
+        services.mysql.enable = true;
+        services.mysql.package = pkgs.mysql;
+        services.mysql.replication.role = "slave";
+        services.mysql.replication.serverId = 3;
+        services.mysql.replication.masterHost = nodes.master.config.networking.hostName;
+        services.mysql.replication.masterUser = replicateUser;
+        services.mysql.replication.masterPassword = replicatePassword;
+      };
+  };
+
+  testScript = ''
+    $master->start;
+    $master->waitForUnit("mysql");
+    $slave1->start;
+    $slave2->start;
+    $slave1->waitForUnit("mysql");
+    $slave2->waitForUnit("mysql");
+    $slave2->sleep(100); # Hopefully this is long enough!!
+    $slave2->succeed("echo 'use testdb; select * from tests' | mysql -u root -N | grep 4");
+  '';
+}
diff --git a/nixos/modules/services/databases/tests/mysql.nix b/nixos/modules/services/databases/tests/mysql.nix
new file mode 100644
index 000000000000..b99278ddb704
--- /dev/null
+++ b/nixos/modules/services/databases/tests/mysql.nix
@@ -0,0 +1,25 @@
+{ pkgs, ...} : {
+  name = "mysql";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ eelco chaoflow shlevy ];
+  };
+
+  nodes = {
+    master =
+      { pkgs, config, ... }:
+
+      {
+        services.mysql.enable = true;
+        services.mysql.initialDatabases = [ { name = "testdb"; schema = ./testdb.sql; } ];
+        services.mysql.package = pkgs.mysql;
+      };
+  };
+
+  testScript = ''
+    startAll;
+
+    $master->waitForUnit("mysql");
+    $master->sleep(10); # Hopefully this is long enough!!
+    $master->succeed("echo 'use testdb; select * from tests' | mysql -u root -N | grep 4");
+  '';
+}
diff --git a/nixos/modules/services/databases/tests/testdb.sql b/nixos/modules/services/databases/tests/testdb.sql
new file mode 100644
index 000000000000..4fb28fea3df9
--- /dev/null
+++ b/nixos/modules/services/databases/tests/testdb.sql
@@ -0,0 +1,10 @@
+create table tests
+( Id   INTEGER      NOT NULL,
+  Name VARCHAR(255) NOT NULL,
+  primary key(Id)
+);
+
+insert into tests values (1, 'a');
+insert into tests values (2, 'b');
+insert into tests values (3, 'c');
+insert into tests values (4, 'd');
diff --git a/nixos/release.nix b/nixos/release.nix
index ebd6189f98ab..9846b8cb2b9d 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -282,8 +282,6 @@ in rec {
   tests.misc = callTest tests/misc.nix {};
   tests.mongodb = callTest tests/mongodb.nix {};
   tests.mumble = callTest tests/mumble.nix {};
-  tests.mysql = callTest tests/mysql.nix {};
-  tests.mysqlReplication = callTest tests/mysql-replication.nix {};
   tests.nat.firewall = callTest tests/nat.nix { withFirewall = true; };
   tests.nat.standalone = callTest tests/nat.nix { withFirewall = false; };
   tests.networking.networkd = callSubTests tests/networking.nix { networkd = true; };
diff --git a/nixos/tests/mysql-replication.nix b/nixos/tests/mysql-replication.nix
deleted file mode 100644
index b20bce8edce6..000000000000
--- a/nixos/tests/mysql-replication.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-import ./make-test.nix ({ pkgs, ...} :
-
-let
-  replicateUser = "replicate";
-  replicatePassword = "secret";
-in
-
-{
-  name = "mysql-replication";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ eelco chaoflow shlevy ];
-  };
-
-  nodes = {
-    master =
-      { pkgs, config, ... }:
-
-      {
-        services.mysql.enable = true;
-        services.mysql.package = pkgs.mysql;
-        services.mysql.replication.role = "master";
-        services.mysql.replication.slaveHost = "%";
-        services.mysql.replication.masterUser = replicateUser;
-        services.mysql.replication.masterPassword = replicatePassword;
-        services.mysql.initialDatabases = [ { name = "testdb"; schema = ./testdb.sql; } ];
-        networking.firewall.allowedTCPPorts = [ 3306 ];
-      };
-
-    slave1 =
-      { pkgs, config, nodes, ... }:
-
-      {
-        services.mysql.enable = true;
-        services.mysql.package = pkgs.mysql;
-        services.mysql.replication.role = "slave";
-        services.mysql.replication.serverId = 2;
-        services.mysql.replication.masterHost = nodes.master.config.networking.hostName;
-        services.mysql.replication.masterUser = replicateUser;
-        services.mysql.replication.masterPassword = replicatePassword;
-      };
-
-    slave2 =
-      { pkgs, config, nodes, ... }:
-
-      {
-        services.mysql.enable = true;
-        services.mysql.package = pkgs.mysql;
-        services.mysql.replication.role = "slave";
-        services.mysql.replication.serverId = 3;
-        services.mysql.replication.masterHost = nodes.master.config.networking.hostName;
-        services.mysql.replication.masterUser = replicateUser;
-        services.mysql.replication.masterPassword = replicatePassword;
-      };
-  };
-
-  testScript = ''
-    $master->start;
-    $master->waitForUnit("mysql");
-    $slave1->start;
-    $slave2->start;
-    $slave1->waitForUnit("mysql");
-    $slave2->waitForUnit("mysql");
-    $slave2->sleep(100); # Hopefully this is long enough!!
-    $slave2->succeed("echo 'use testdb; select * from tests' | mysql -u root -N | grep 4");
-  '';
-})
diff --git a/nixos/tests/mysql.nix b/nixos/tests/mysql.nix
deleted file mode 100644
index baaebf9f10db..000000000000
--- a/nixos/tests/mysql.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "mysql";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ eelco chaoflow shlevy ];
-  };
-
-  nodes = {
-    master =
-      { pkgs, config, ... }:
-
-      {
-        services.mysql.enable = true;
-        services.mysql.initialDatabases = [ { name = "testdb"; schema = ./testdb.sql; } ];
-        services.mysql.package = pkgs.mysql;
-      };
-  };
-
-  testScript = ''
-    startAll;
-
-    $master->waitForUnit("mysql");
-    $master->sleep(10); # Hopefully this is long enough!!
-    $master->succeed("echo 'use testdb; select * from tests' | mysql -u root -N | grep 4");
-  '';
-})
diff --git a/nixos/tests/testdb.sql b/nixos/tests/testdb.sql
deleted file mode 100644
index 4fb28fea3df9..000000000000
--- a/nixos/tests/testdb.sql
+++ /dev/null
@@ -1,10 +0,0 @@
-create table tests
-( Id   INTEGER      NOT NULL,
-  Name VARCHAR(255) NOT NULL,
-  primary key(Id)
-);
-
-insert into tests values (1, 'a');
-insert into tests values (2, 'b');
-insert into tests values (3, 'c');
-insert into tests values (4, 'd');
