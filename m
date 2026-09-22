From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/tests/fail2ban: add subtests verifying the generated configuration
Date: Tue, 22 Sep 2026 08:07:17 +0000
Message-ID: <565770.patch.4d2e8a2caf57@nixpkgs.nixlore.dev>
In-Reply-To: <565770@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770/commits/4d2e8a2caf57a7b2f7f5fc5a3c762344069942d2
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/fail2ban.nix | 124 ++++++++++++++++++++++++++++++---------
 1 file changed, 95 insertions(+), 29 deletions(-)

diff --git a/nixos/tests/fail2ban.nix b/nixos/tests/fail2ban.nix
index 9cd9b09b5013..d10a00420513 100644
--- a/nixos/tests/fail2ban.nix
+++ b/nixos/tests/fail2ban.nix
@@ -7,17 +7,53 @@
       enable = true;
       bantime-increment.enable = true;
 
-      jails = {
-        # A jail whose name and filter do _not_ match
-        custom-dropbear.filter = "dropbear";
-        # A jail whose filter contains a list value
-        custom-list.filter = {
-          Definition = {
-            failregex = [
-              "^.*custom auth failure 1 from <HOST>$"
-              "^.*custom auth failure 2 from <HOST>$"
-            ];
-          };
+      # a jail whose name and filter do _not_ match
+      jails.named-filter.filter = "an existing filter with a different name";
+      filters."an existing filter with a different name".Definition.failregex = "example regex: <HOST>";
+
+      # a jail which has a custom filter
+      jails.custom-filter = {
+        filter.Definition.failregex = "inline filter test: <HOST>";
+      };
+
+      # a jail which references a partially overridden action
+      jails.action-override = {
+        filter = "an existing filter with a different name";
+        settings = {
+          destemail = "example@localhost";
+          mta = "sendmail";
+          action_mwl = [
+            "%(action_)s"
+            "%(mta)s-whois-matches[sender=\"%(sender)s\", dest=\"%(destemail)s\", chain=\"%(chain)s\"]"
+          ];
+          action = "%(action_mwl)s";
+        };
+      };
+
+      # a jail referencing a custom action and filter
+      jails.test-jail = {
+        filter = "example";
+        settings.action = "test-action";
+      };
+      actions.test-action.Definition = {
+        actionban = "echo 'Test action ban'";
+        actionunban = "echo 'Test action unban'";
+      };
+
+      # examples from the options
+      actions.sendmail-common.Definition = {
+        actionstart = "";
+        actionstop = "";
+      };
+      filters.example = {
+        INCLUDES.before = "common.conf";
+        Definition = {
+          failregex = [
+            "^%(__prefix_line)s<HOST>: Login failed:"
+            "^%(__prefix_line)s<HOST>: Two-factor challenge failed:"
+            "^%(__prefix_line)s<HOST>: Trusted domain error."
+          ];
+          journalmatch = "_SYSTEMD_UNIT=example.service";
         };
       };
     };
@@ -49,6 +85,28 @@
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
+    def assertRestartTrigger(file, triggers):
+      store_file = machine.succeed(f"readlink -f '{file}'").strip()
+      t.assertIn(
+        store_file,
+        triggers,
+        msg=f"The store entry referenced by {file} is not part of X-Restart-Triggers"
+      )
+
     with fail2ban_running:
       with subtest("Verify reported versions"):
         clientVersion = machine.succeed("fail2ban-client -V").rstrip()
@@ -61,6 +119,32 @@
         # Verify that the socket is reachable via the fail2ban group
         machine.succeed("sudo -u nobody -g fail2ban fail2ban-client ping")
 
+      with subtest("Verify the generated configuration"):
+        machine.succeed("fail2ban-client --test")
+        assertAction("test-jail", "test-action", "actionban", "echo 'Test action ban'")
+        assertAction("test-jail", "test-action", "actionunban", "echo 'Test action unban'")
+        assertFailRegex(
+          "test-jail",
+          "[^\n]+: Login failed:",
+          "[^\n]+: Two-factor challenge failed:",
+          "[^\n]+: Trusted domain error."
+        )
+        assertFailRegex("named-filter", "example regex: [^\n]+")
+        assertFailRegex("custom-filter", "inline filter test: [^\n]+")
+        assertAction("action-override", "sendmail-whois-matches", "actionstart", "")
+        assertAction("action-override", "sendmail-whois-matches", "actionstop", "")
+
+      with subtest("Verify that custom filters and actions are included in X-Restart-Triggers"):
+        triggers_file = machine.succeed(
+          "systemctl cat fail2ban.service | sed -n 's/^X-Restart-Triggers=//p'"
+        ).strip()
+        triggers = machine.succeed(f"cat {triggers_file}").strip().split()
+        assertRestartTrigger("/etc/fail2ban/action.d/test-action.local", triggers)
+        assertRestartTrigger("/etc/fail2ban/action.d/sendmail-common.local", triggers)
+        assertRestartTrigger("/etc/fail2ban/filter.d/an existing filter with a different name.local", triggers)
+        assertRestartTrigger("/etc/fail2ban/filter.d/nixos-custom-filter.local", triggers)
+        assertRestartTrigger("/etc/fail2ban/filter.d/example.local", triggers)
+
       with subtest("Verify there is not ban and the port is reachable from the client"):
         machine.succeed(f"test 0 -eq $(fail2ban-client get sshd banned {client_addr})")
         client.succeed(f"nc -w3 -z {machine_addr} 22")
@@ -82,24 +166,6 @@
         matches = machine.succeed(f"fail2ban-regex -o matches '{line}' '{regex}'")
         t.assertIn(line, matches)
 
-      with subtest("Verify that jails referencing a filter by string name load properly"):
-        machine.succeed("fail2ban-client status custom-dropbear")
-        regexes = machine.succeed("fail2ban-client get custom-dropbear failregex")
-        t.assertIn("[0]:", regexes)
-
-      with subtest("Verify that filters with list values get serialized correctly"):
-        regexes = machine.succeed("fail2ban-client get custom-list failregex")
-        t.assertIn("|- [0]: ^.*custom auth failure 1 from ", regexes)
-        t.assertIn("`- [1]: ^.*custom auth failure 2 from ", regexes)
-
-      with subtest("Verify that custom filters are included in fail2ban.service"):
-        triggers_file = machine.succeed(
-          "systemctl cat fail2ban.service | sed -n 's/^X-Restart-Triggers=//p'"
-        ).strip()
-        triggers = machine.succeed(f"cat {triggers_file}")
-        custom_filter = machine.succeed("readlink -f /etc/fail2ban/filter.d/nixos-custom-list.local").strip()
-        t.assertIn(custom_filter, triggers)
-
     with subtest("Verify that socket activation works"):
       machine.succeed("systemctl stop fail2ban.service")
       machine.require_unit_state("fail2ban.service", "inactive")
