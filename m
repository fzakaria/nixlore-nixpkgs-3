From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests/accountsservice: test immutable users
Date: Tue, 24 Nov 2026 16:11:38 +0000
Message-ID: <592634.patch.cf8a8dd6d861@nixpkgs.nixlore.dev>
In-Reply-To: <592634@nixpkgs.nixlore.dev>
References: <592634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592634/commits/cf8a8dd6d8614657c28a84b35c62bef9b7418545
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a node with `users.mutableUsers = false`. Check that users are still listed for the greeter, that they can still set their icon, email and language, that every method that changes users is rejected, that `/etc/passwd`, `/etc/shadow` and `/etc/group` do not change, and that the daemon cannot write to `/etc` or home folders. Check that users can still be created, renamed and deleted on the node with mutable users.

Assisted-By: Claude Code Opus 5.5
---
 nixos/tests/accountsservice.nix | 113 +++++++++++++++++++++++++++-----
 1 file changed, 98 insertions(+), 15 deletions(-)

diff --git a/nixos/tests/accountsservice.nix b/nixos/tests/accountsservice.nix
index 95da652b0a97..bb122ad295c6 100644
--- a/nixos/tests/accountsservice.nix
+++ b/nixos/tests/accountsservice.nix
@@ -1,26 +1,109 @@
-{ ... }:
+{ pkgs, ... }:
 
+let
+  alice = {
+    isNormalUser = true;
+    description = "Alice";
+  };
+  icon = "${pkgs.nixos-icons}/share/icons/hicolor/48x48/apps/nix-snowflake.png";
+in
 {
   name = "accountsservice";
 
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      environment.systemPackages = with pkgs; [ jq ];
-
+  nodes = {
+    machine = {
+      environment.systemPackages = [ pkgs.jq ];
       services.accounts-daemon.enable = true;
+      security.polkit.enable = true;
+      users.users.alice = alice;
+    };
 
-      users.users.alice = {
-        isNormalUser = true;
-        description = "Alice";
-      };
+    immutable = {
+      environment.systemPackages = [ pkgs.jq ];
+      services.accounts-daemon.enable = true;
+      security.polkit.enable = true;
+      users.mutableUsers = false;
+      users.allowNoPasswordLogin = true;
+      users.users.alice = alice;
     };
+  };
 
   testScript = ''
-    machine.start_job("accounts-daemon.service")
-    machine.wait_for_unit("accounts-daemon.service")
-    user = machine.succeed("busctl call -j org.freedesktop.Accounts /org/freedesktop/Accounts org.freedesktop.Accounts FindUserByName s alice | jq -j '.data[]'")
-    name = machine.succeed(f"busctl get-property -j org.freedesktop.Accounts {user} org.freedesktop.Accounts.User RealName | jq -j .data")
-    t.assertEqual(name, "Alice")
+    accounts = "busctl call org.freedesktop.Accounts /org/freedesktop/Accounts org.freedesktop.Accounts"
+    not_supported = "not supported without users.mutableUsers"
+
+    def find_user(machine, name):
+        return machine.succeed(f"busctl call -j org.freedesktop.Accounts /org/freedesktop/Accounts org.freedesktop.Accounts FindUserByName s {name} | jq -j '.data[]'")
+
+    def get_property(machine, user, name):
+        return machine.succeed(f"busctl get-property -j org.freedesktop.Accounts {user} org.freedesktop.Accounts.User {name} | jq -j .data")
+
+    def call_user(user, method, signature, *args):
+        return f"busctl call -- org.freedesktop.Accounts {user} org.freedesktop.Accounts.User {method} {signature} {' '.join(args)}"
+
+    def as_alice(command):
+        return f"su - alice -c '{command}'"
+
+    def run_in_daemon_namespace(machine, command):
+        return machine.execute(f"nsenter -t $(systemctl show -p MainPID --value accounts-daemon) -m {command}")
+
+    start_all()
+
+    for m in [machine, immutable]:
+        m.start_job("accounts-daemon.service")
+        m.wait_for_unit("accounts-daemon.service")
+        t.assertEqual(get_property(m, find_user(m, "alice"), "RealName"), "Alice")
+
+    with subtest("Mutable users can still be created, renamed and deleted"):
+        machine.succeed(f"{accounts} CreateUser ssi bob Bob 0")
+        machine.succeed("getent passwd bob")
+        bob = find_user(machine, "bob")
+        machine.succeed(call_user(bob, "SetRealName", "s", "Robert"))
+        machine.wait_until_succeeds("getent passwd bob | grep -q Robert")
+        machine.succeed(f"{accounts} DeleteUser xb $(id -u bob) true")
+        machine.fail("getent passwd bob")
+
+    user = find_user(immutable, "alice")
+    shadow = immutable.succeed("sha256sum /etc/passwd /etc/shadow /etc/group")
+
+    with subtest("Immutable users are listed for the greeter"):
+        t.assertIn(user, immutable.succeed(f"{accounts} ListCachedUsers"))
+        t.assertEqual(get_property(immutable, user, "LocalAccount"), "true")
+
+    with subtest("Immutable users can change their own icon, email and language"):
+        immutable.succeed("install -o alice -m 600 ${icon} /home/alice/face.png")
+        immutable.succeed(as_alice(call_user(user, "SetIconFile", "s", "/home/alice/face.png")))
+        immutable.succeed("cmp ${icon} /var/lib/AccountsService/icons/alice")
+        immutable.succeed("install -o alice -m 600 ${icon} /tmp/face.png")
+        immutable.succeed(as_alice(call_user(user, "SetIconFile", "s", "/tmp/face.png")))
+        immutable.succeed(as_alice(call_user(user, "SetEmail", "s", "alice@example.org")))
+        immutable.succeed(as_alice(call_user(user, "SetLanguage", "s", "en_US.UTF-8")))
+        immutable.succeed("grep -q alice@example.org /var/lib/AccountsService/users/alice")
+        t.assertEqual(get_property(immutable, user, "Email"), "alice@example.org")
+
+    with subtest("Immutable users cannot be changed"):
+        for method, signature, args in [
+            ("SetRealName", "s", ["Eve"]),
+            ("SetAccountType", "i", ["1"]),
+            ("SetAutomaticLogin", "b", ["true"]),
+            ("SetPasswordExpirationPolicy", "xxxx", ["0", "99999", "7", "-1"]),
+            ("SetUserExpirationPolicy", "x", ["-1"]),
+        ]:
+            t.assertIn(not_supported, immutable.fail(f"{call_user(user, method, signature, *args)} 2>&1"))
+        own_expiration_policy = call_user(user, "SetPasswordExpirationPolicy", "xxxx", "0", "99999", "7", "-1")
+        t.assertIn(not_supported, immutable.fail(f"{as_alice(own_expiration_policy)} 2>&1"))
+        t.assertIn(not_supported, immutable.fail(f"{accounts} CreateUser ssi bob Bob 0 2>&1"))
+        t.assertEqual(immutable.succeed("sha256sum /etc/passwd /etc/shadow /etc/group"), shadow)
+
+    with subtest("The daemon cannot write to /etc or home directories with immutable users"):
+        for path in ["/etc/probe", "/root/probe", "/home/alice/probe"]:
+            status, output = run_in_daemon_namespace(immutable, f"touch {path}")
+            t.assertNotEqual(status, 0, f"daemon namespace could write {path}")
+        status, _ = run_in_daemon_namespace(machine, "touch /etc/probe")
+        t.assertEqual(status, 0, "mutable users must keep write access to /etc")
+
+    with subtest("No assertion failures in the daemon"):
+        for m in [machine, immutable]:
+            m.fail("journalctl -b -u accounts-daemon --no-pager | grep -iE 'critical|assertion'")
   '';
 }
