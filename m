From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam: make lastlog optional by default
Date: Tue, 28 Jul 2026 09:01:18 +0000
Message-ID: <546598.patch.28f3e517b6b2@nixpkgs.nixlore.dev>
In-Reply-To: <546598@nixpkgs.nixlore.dev>
References: <546598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546598/commits/28f3e517b6b249b389c1130a1453d02453883530
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the disk is full, it will block *all* logins including root. So make
it optional by default, so a disk failure doesn't soft brick the system.

Setting required to true makes it required again.
---
 nixos/modules/security/pam.nix  | 14 +++++++-
 nixos/tests/pam/pam-lastlog.nix | 63 ++++++++++++++++++++++++---------
 2 files changed, 59 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index db800be0dcce..7b5e8cbdda56 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -612,6 +612,18 @@ let
             description = "Whether to update {file}`/var/log/wtmp`.";
           };
 
+          require = lib.mkOption {
+            default = false;
+            example = true;
+            type = lib.types.bool;
+            description = ''
+              Whether to require login auditing. By default this is false,
+              because a full disk or other scenario in which writing to the
+              database fails will cause the system to deny all logins. If this
+              behaviour is instead desired, set this option to true.
+            '';
+          };
+
           silent = lib.mkOption {
             default = true;
             example = false;
@@ -1592,7 +1604,7 @@ let
               {
                 name = "lastlog";
                 enable = cfg.lastlog.enable;
-                control = "required";
+                control = if cfg.lastlog.require then "required" else "optional";
                 modulePath = "${pkgs.util-linux.lastlog}/lib/security/pam_lastlog2.so";
                 settings = {
                   inherit (cfg.lastlog) silent;
diff --git a/nixos/tests/pam/pam-lastlog.nix b/nixos/tests/pam/pam-lastlog.nix
index 4d1dab8e7150..e2086205de74 100644
--- a/nixos/tests/pam/pam-lastlog.nix
+++ b/nixos/tests/pam/pam-lastlog.nix
@@ -3,30 +3,59 @@
 {
   name = "pam-lastlog";
 
-  nodes.machine =
-    { ... }:
-    {
-      imports = [ ../common/user-account.nix ];
-    };
+  nodes = {
+    machine1 =
+      { ... }:
+      {
+        imports = [ ../common/user-account.nix ];
+      };
+
+    machine2 =
+      { ... }:
+      {
+        imports = [ ../common/user-account.nix ];
+        security.pam.services.login.lastlog.require = true;
+      };
+  };
 
   testScript = ''
-    with subtest("Test legacy lastlog import"):
-      # create old lastlog file to test import
-      # empty = nothing will actually be imported, but the service will run
-      machine.succeed("touch /var/log/lastlog")
-      machine.wait_for_unit("lastlog2-import.service")
-      machine.succeed("journalctl -b --grep 'Starting Import lastlog data into lastlog2 database'")
-      machine.succeed("stat /var/log/lastlog.migrated")
+    start_all()
 
-    with subtest("Test lastlog entries are created by logins"):
+    def login(machine, succeed=True):
       machine.wait_for_unit("multi-user.target")
       machine.wait_until_tty_matches("1", "login: ")
       machine.send_chars("alice\n")
       machine.wait_until_tty_matches("1", "Password: ")
       machine.send_chars("foobar\n")
-      machine.wait_until_succeeds("pgrep -u alice bash")
-      print(machine.succeed("lastlog2 --active --user alice"))
-      machine.succeed("stat /var/lib/lastlog/lastlog2.db")
-      machine.send_chars("exit\n")
+      if succeed:
+        machine.wait_until_succeeds("pgrep -u alice bash")
+        print(machine.succeed("lastlog2 --active --user alice"))
+        machine.succeed("stat /var/lib/lastlog/lastlog2.db")
+        machine.send_chars("exit\n")
+      else:
+        machine.wait_until_tty_matches("1", "login: ")
+
+    with subtest("Test legacy lastlog import"):
+      # create old lastlog file to test import
+      # empty = nothing will actually be imported, but the service will run
+      machine1.succeed("touch /var/log/lastlog")
+      machine1.wait_for_unit("lastlog2-import.service")
+      machine1.succeed("journalctl -b --grep 'Starting Import lastlog data into lastlog2 database'")
+      machine1.succeed("stat /var/log/lastlog.migrated")
+
+    with subtest("Test lastlog entries are created by logins"):
+      login(machine1)
+
+    with subtest("Test login succeeds with read-only disk by default"):
+      machine1.succeed("mount -o bind,ro /var /var")
+      login(machine1)
+      machine1.succeed("umount /var")
+
+    with subtest("Test login fails with read-only disk when disallowed"):
+      machine2.succeed("mount -o bind,ro /var /var")
+      login(machine2, succeed=False)
+      machine2.wait_until_succeeds("journalctl --grep='SQL error: attempt to write a readonly database'")
+      machine2.fail("pgrep -u alice bash")
+      machine2.succeed("umount /var")
   '';
 }
