From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/tests/fail2ban: add subtest verifying the generated configuration
Date: Tue, 22 Sep 2026 08:07:17 +0000
Message-ID: <565770.patch.8c04c3d78ddc@nixpkgs.nixlore.dev>
In-Reply-To: <565770@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770/commits/8c04c3d78ddc75aa0b184b13e0aaa5cc890e2111
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/fail2ban.nix | 59 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/nixos/tests/fail2ban.nix b/nixos/tests/fail2ban.nix
index 0d4934b3cecd..6ba85c2be3fc 100644
--- a/nixos/tests/fail2ban.nix
+++ b/nixos/tests/fail2ban.nix
@@ -6,6 +6,42 @@
     services.fail2ban = {
       enable = true;
       bantime-increment.enable = true;
+      jails.inline-filter-override = {
+        filter.Definition.failregex = "inline filter test: <HOST>";
+        settings = {
+          destemail = "example@localhost";
+          mta = "sendmail";
+          action_mwl = ''
+            %(action_)s
+              %(mta)s-whois-matches[sender="%(sender)s", dest="%(destemail)s", chain="%(chain)s"]
+          '';
+          action = "%(action_mwl)s";
+        };
+      };
+      jails.test-jail = {
+        filter = "example";
+        settings.action = "test-action";
+      };
+      actions.test-action.Definition = {
+        actionban = "echo 'Test action ban'";
+        actionunban = "echo 'Test action unban'";
+      };
+      # test examples
+      actions.sendmail-common.Definition = {
+        actionstart = "";
+        actionstop = "";
+      };
+      filters.example = {
+        INCLUDES.before = "common.conf";
+        Definition = {
+          failregex = ''
+            ^%(__prefix_line)s<HOST>: Login failed:
+              ^%(__prefix_line)s<HOST>: Two-factor challenge failed:
+              ^%(__prefix_line)s<HOST>: Trusted domain error.
+          '';
+          journalmatch = "_SYSTEMD_UNIT=example.service";
+        };
+      };
     };
     services.openssh.enable = true;
     networking.nftables.enable = true;
@@ -35,6 +71,20 @@
     def fail2ban_running():
       machine.require_unit_state("fail2ban.service", "active")
 
+    def assertFailRegex(jail, *regex):
+      output = machine.succeed(f"fail2ban-client get {jail} failregex")
+      regex = "^The following regular expression are defined:\n"
+      for i in range(0, len(regex) - 1):
+        regex += f"|- \\[{i}\\]: {regex[i]}\n"
+      regex += f"`- \\[{len(regex) - 1}\\]: {regex[-1]}\n$"
+      t.assertRegex(output, regex)
+
+    def assertAction(jail, action, attr, expected):
+      output = machine.succeed(
+        f"fail2ban-client get {jail} action {action} {attr}"
+      ).rstrip()
+      t.assertEqual(output, expected)
+
     with fail2ban_running:
       with subtest("Verify reported versions"):
         clientVersion = machine.succeed("fail2ban-client -V").rstrip()
@@ -47,6 +97,15 @@
         # Verify that the socket is reachable via the fail2ban group
         machine.succeed("sudo -u nobody -g fail2ban fail2ban-client ping")
 
+      with subtest("Verify the generated configuration"):
+        machine.succeed("fail2ban-client --test")
+        assertAction("test-jail", "test-action", "actionban", "echo 'Test action ban'")
+        assertAction("test-jail", "test-action", "actionunban", "echo 'Test action unban'")
+        assertAction("inline-filter-override", "sendmail-whois-matches", "actionstart", "")
+        assertAction("inline-filter-override", "sendmail-whois-matches", "actionstop", "")
+        assertFailRegex("test-jail", "[^\n]+", "[^\n]+", "[^\n]+")
+        assertFailRegex("inline-filter-override", "inline filter test: [^\n]+")
+
       with subtest("Verify there is not ban and the port is reachable from the client"):
         machine.succeed(f"test 0 -eq $(fail2ban-client get sshd banned {client_addr})")
         client.succeed(f"nc -w3 -z {machine_addr} 22")
