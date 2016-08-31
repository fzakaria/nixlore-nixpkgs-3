From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/59] postgresql test: move to module
Date: Wed, 31 Aug 2016 05:14:13 +0000
Message-ID: <18142.patch.eb837ffa2a2c@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/eb837ffa2a2c8c6c9149b43c604ddeaeb30eb091
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/databases/postgresql.nix |  7 ++++-
 .../services/databases/tests/postgresql.nix   | 26 +++++++++++++++++++
 nixos/release.nix                             |  1 -
 nixos/tests/postgresql.nix                    | 26 -------------------
 4 files changed, 32 insertions(+), 28 deletions(-)
 create mode 100644 nixos/modules/services/databases/tests/postgresql.nix
 delete mode 100644 nixos/tests/postgresql.nix

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 24ef4637ec98..825e8bd6dceb 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -255,6 +255,11 @@ in
 
   };
 
-  meta.doc = ./postgresql.xml;
+  meta = {
+    doc = ./postgresql.xml;
+    tests = {
+      postgresql = ./tests/postgresql.nix;
+    };
+  };
 
 }
diff --git a/nixos/modules/services/databases/tests/postgresql.nix b/nixos/modules/services/databases/tests/postgresql.nix
new file mode 100644
index 000000000000..4bd27cab1f28
--- /dev/null
+++ b/nixos/modules/services/databases/tests/postgresql.nix
@@ -0,0 +1,26 @@
+{ pkgs, ...} : {
+  name = "postgresql";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ zagy ];
+  };
+
+  nodes = {
+    master =
+      { pkgs, config, ... }:
+
+      {
+        services.postgresql.enable = true;
+        services.postgresql.initialScript =  pkgs.writeText "postgresql-init.sql"
+          ''
+          CREATE ROLE postgres WITH superuser login createdb;
+          '';
+      };
+  };
+
+  testScript = ''
+    startAll;
+    $master->waitForUnit("postgresql");
+    $master->sleep(10); # Hopefully this is long enough!!
+    $master->succeed("echo 'select 1' | sudo -u postgres psql");
+  '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index 06657a99953a..5665ee264cb8 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -292,7 +292,6 @@ in rec {
   tests.nfs4 = callTest tests/nfs.nix { version = 4; };
   tests.nsd = callTest tests/nsd.nix {};
   #tests.panamax = hydraJob (import tests/panamax.nix { system = "x86_64-linux"; });
-  tests.postgresql = callTest tests/postgresql.nix {};
   tests.printing = callTest tests/printing.nix {};
   tests.proxy = callTest tests/proxy.nix {};
   tests.pumpio = callTest tests/pump.io.nix {};
diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
deleted file mode 100644
index f17384b44ba6..000000000000
--- a/nixos/tests/postgresql.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-import ./make-test.nix ({ pkgs, ...} : {
-  name = "postgresql";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ zagy ];
-  };
-
-  nodes = {
-    master =
-      { pkgs, config, ... }:
-
-      {
-        services.postgresql.enable = true;
-        services.postgresql.initialScript =  pkgs.writeText "postgresql-init.sql"
-          ''
-          CREATE ROLE postgres WITH superuser login createdb;
-          '';
-      };
-  };
-
-  testScript = ''
-    startAll;
-    $master->waitForUnit("postgresql");
-    $master->sleep(10); # Hopefully this is long enough!!
-    $master->succeed("echo 'select 1' | sudo -u postgres psql");
-  '';
-})
