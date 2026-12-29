From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/userborn: support users.users.<name>.expires
Date: Tue, 29 Dec 2026 11:40:53 +0000
Message-ID: <608892.patch.197217a8e482@nixpkgs.nixlore.dev>
In-Reply-To: <608892@nixpkgs.nixlore.dev>
References: <608892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608892/commits/197217a8e4823c4b6070bd27e55a4915523bfe8b
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/userborn.nix |  1 +
 nixos/tests/userborn.nix                   | 15 +++++++++++++++
 2 files changed, 16 insertions(+)

diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
index ed9413f02ca9..c88266cb721b 100644
--- a/nixos/modules/services/system/userborn.nix
+++ b/nixos/modules/services/system/userborn.nix
@@ -37,6 +37,7 @@ let
         hashedPasswordFile
         initialPassword
         initialHashedPassword
+        expires
         ;
       isNormal = opts.isNormalUser;
       shell = utils.toShellPath opts.shell;
diff --git a/nixos/tests/userborn.nix b/nixos/tests/userborn.nix
index 7932a73b7c9b..3d2db80451ef 100644
--- a/nixos/tests/userborn.nix
+++ b/nixos/tests/userborn.nix
@@ -35,6 +35,7 @@ in
         normalo = {
           isNormalUser = true;
           password = normaloPassword;
+          expires = "1990-01-01";
         };
         sysuser = {
           isSystemUser = true;
@@ -58,6 +59,7 @@ in
           };
           normalo = {
             hashedPassword = updatedNormaloHashedPassword;
+            expires = lib.mkForce null;
           };
           sysuser = {
             initialHashedPassword = lib.mkForce updatedSysuserInitialHashedPassword;
@@ -65,6 +67,7 @@ in
           new-normalo = {
             isNormalUser = true;
             hashedPassword = newNormaloHashedPassword;
+            expires = "2990-01-01";
           };
           normalo-disabled = {
             enable = false;
@@ -79,6 +82,9 @@ in
   };
 
   testScript = ''
+    def expiration_field(user):
+      return machine.succeed(f"getent shadow {user}").split(":")[7]
+
     machine.wait_for_unit("userborn.service")
 
     with subtest("Correct mode on the password files"):
@@ -95,6 +101,9 @@ in
       assert 1000 <= int(machine.succeed("id --user normalo")), "normalo user doesn't have a normal UID"
       assert machine.succeed("stat -c '%U' /home/normalo") == "normalo\n"
 
+    with subtest("normalo account is expired"):
+      t.assertEqual("7305", expiration_field("normalo"))
+
     with subtest("system user is created with correct password"):
       print(machine.succeed("getent passwd sysuser"))
       assert 1000 > int(machine.succeed("id --user sysuser")), "sysuser user doesn't have a system UID"
@@ -124,6 +133,9 @@ in
       print(machine.succeed("getent passwd normalo"))
       assert "${updatedNormaloHashedPassword}" in machine.succeed("getent shadow normalo"), "normalo user password is not updated"
 
+    with subtest("normalo account expiration is cleared"):
+      t.assertEqual("", expiration_field("normalo"))
+
     with subtest("system user password is NOT updated"):
       print(machine.succeed("getent passwd sysuser"))
       assert "${sysuserInitialHashedPassword}" in machine.succeed("getent shadow sysuser"), "sysuser user password is not updated"
@@ -134,6 +146,9 @@ in
       assert machine.succeed("stat -c '%U' /home/new-normalo") == "new-normalo\n"
       assert "${newNormaloHashedPassword}" in machine.succeed("getent shadow new-normalo"), "new-normalo user password is not correct"
 
+    with subtest("new-normalo account expires in the future"):
+      t.assertEqual("372548", expiration_field("new-normalo"))
+
     with subtest("new-group group is created after switching to new generation"):
       print(machine.succeed("getent group new-group"))
 
