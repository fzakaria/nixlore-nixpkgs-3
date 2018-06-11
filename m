From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add test for initialHomeContents option
Date: Mon, 11 Jun 2018 19:33:37 +0000
Message-ID: <41858.patch.e406c2d95d49@nixpkgs.nixlore.dev>
In-Reply-To: <41858@nixpkgs.nixlore.dev>
References: <41858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41858/commits/e406c2d95d497da3ca6d05ac0c0a84188d372bed
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix                     |  1 +
 nixos/tests/initial-home-contents.nix | 27 +++++++++++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 nixos/tests/initial-home-contents.nix

diff --git a/nixos/release.nix b/nixos/release.nix
index 78448b5c9701..53300505d472 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -337,6 +337,7 @@ in rec {
   tests.mumble = callTest tests/mumble.nix {};
   tests.munin = callTest tests/munin.nix {};
   tests.mutableUsers = callTest tests/mutable-users.nix {};
+  tests.initialHomeContents = callTest tests/initial-home-contents.nix {};
   tests.mysql = callTest tests/mysql.nix {};
   tests.mysqlBackup = callTest tests/mysql-backup.nix {};
   tests.mysqlReplication = callTest tests/mysql-replication.nix {};
diff --git a/nixos/tests/initial-home-contents.nix b/nixos/tests/initial-home-contents.nix
new file mode 100644
index 000000000000..39d2827839f4
--- /dev/null
+++ b/nixos/tests/initial-home-contents.nix
@@ -0,0 +1,27 @@
+import ./make-test.nix ({ pkgs, ...} : {
+  name = "initial-home-contents";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ bobvanderlinden ];
+  };
+
+  nodes = {
+    machine = { config, lib, pkgs, ... }: {
+      users.users.testuser = {
+        isNormalUser = true;
+        home = "/home/testuser";
+        initialHomeContents = pkgs.runCommand "homecontent" {} ''
+          mkdir -p $out/new-directory
+          touch $out/new-file
+        '';
+      };
+    };
+  };
+
+  testScript = {nodes, ...}: ''
+    $machine->start();
+    $machine->waitForUnit("default.target");
+
+    $machine->succeed("test -d /home/testuser/new-directory");
+    $machine->succeed("test -f /home/testuser/new-file");
+  '';
+})
