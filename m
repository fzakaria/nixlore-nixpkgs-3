From: "Jacek Galowicz" <jacek.galowicz@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixosTests.initdb: port to python
Date: Wed, 08 Jan 2020 09:58:19 +0000
Message-ID: <77303.patch.c44331dd5d5d@nixpkgs.nixlore.dev>
In-Reply-To: <77303@nixpkgs.nixlore.dev>
References: <77303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77303/commits/c44331dd5d5d54db20b941bb8c04dcf8f143648b
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/initdb.nix | 41 +++++++++++++++++------------------------
 1 file changed, 17 insertions(+), 24 deletions(-)

diff --git a/nixos/tests/initdb.nix b/nixos/tests/initdb.nix
index 749d7857a134..e7c83dc4002c 100644
--- a/nixos/tests/initdb.nix
+++ b/nixos/tests/initdb.nix
@@ -1,26 +1,19 @@
-let
-  pkgs = import <nixpkgs> { };
-in
-with import <nixpkgs/nixos/lib/testing.nix> { inherit pkgs; system = builtins.currentSystem; };
-with pkgs.lib;
+import ./make-test-python.nix ({ pkgs, latestKernel ? false, ... }: {
+  name = "pg-initdb";
 
-makeTest {
-    name = "pg-initdb";
+  machine = {...}:
+    {
+      documentation.enable = false;
+      services.postgresql.enable = true;
+      services.postgresql.package = pkgs.postgresql_9_6;
+      environment.pathsToLink = [
+        "/share/postgresql"
+      ];
+    };
 
-    machine = {...}:
-      {
-        documentation.enable = false;
-        services.postgresql.enable = true;
-        services.postgresql.package = pkgs.postgresql_9_6;
-        environment.pathsToLink = [
-          "/share/postgresql"
-        ];
-      };
-
-    testScript = ''
-      $machine->start;
-      $machine->succeed("sudo -u postgres initdb -D /tmp/testpostgres2");
-      $machine->shutdown;
-    '';
-
-  }
\ No newline at end of file
+  testScript = ''
+    machine.start()
+    machine.succeed("sudo -u postgres initdb -D /tmp/testpostgres2")
+    machine.shutdown()
+  '';
+})
