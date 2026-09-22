From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/tests/fail2ban: improve tests
Date: Tue, 22 Sep 2026 08:07:16 +0000
Message-ID: <565770.patch.be547c60ceb1@nixpkgs.nixlore.dev>
In-Reply-To: <565770@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770/commits/be547c60ceb1cdf9959c9129f531a75e77eba2c9
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix `<HOST>` expansion causing tests to fail
- use `subtest` to mark individual properties being checked
- use `polling_condition` to ensure that `fail2ban.service` keeps running
- replace `machine.succeed` with `machine.require_unit_state` to produce better messages
---
 nixos/tests/fail2ban.nix | 117 ++++++++++++++++++++-------------------
 1 file changed, 60 insertions(+), 57 deletions(-)

diff --git a/nixos/tests/fail2ban.nix b/nixos/tests/fail2ban.nix
index 76333a4fbbe5..9cd9b09b5013 100644
--- a/nixos/tests/fail2ban.nix
+++ b/nixos/tests/fail2ban.nix
@@ -45,62 +45,65 @@
     client_addr = "2001:db8:1::1"
     machine_addr = "2001:db8:1::2"
 
-    # Verify that querying the version works
-    clientVersion = machine.succeed("fail2ban-client -V").rstrip()
-    t.assertEqual(clientVersion, "${pkgs.fail2ban.version}")
-    serverVersion = machine.succeed("fail2ban-server -V").rstrip()
-    t.assertEqual(serverVersion, "${pkgs.fail2ban.version}")
-
-    # Verify that the socket is reachable via the fail2ban group
-    machine.succeed("sudo -u nobody -g fail2ban fail2ban-client ping")
-
-    # Verify that fail2ban-client can communicate with the server
-    machine.succeed("fail2ban-client ping")
-
-    # Verify there is not ban and the port is reachable from the client.
-    machine.succeed(f"test 0 -eq $(fail2ban-client get sshd banned {client_addr})")
-    client.succeed(f"nc -w3 -z {machine_addr} 22")
-
-    # Cause authentication failure log entries (detach second command since ban may cause timeout).
-    client.fail(f"sshpass -p 'wrongpassword' ssh -o StrictHostKeyChecking=no {machine_addr}")
-    client.execute(f"sshpass -p 'wrongpassword' ssh -o StrictHostKeyChecking=no {machine_addr} >&2 &")
-
-    # Verify there is a ban and the port is unreachable from the client.
-    machine.wait_until_succeeds(f"test 1 -eq $(fail2ban-client get sshd banned {client_addr})")
-    client.fail(f"nc -w3 -z {machine_addr} 22")
-
-    # Verify that unbanning works
-    machine.succeed(f"fail2ban-client unban {client_addr}")
-    client.succeed(f"nc -w3 -z {machine_addr} 22")
-
-    # Verify that fail2ban-regex works
-    regex = r"^matching log entry: <HOST>$"
-    line = "matching log entry: 1.2.3.4"
-    matches = machine.succeed(f"fail2ban-regex -o matches '{line}' '{regex}'")
-    t.assertIn(line, matches)
-
-    # Verify that socket activation works
-    machine.succeed("systemctl stop fail2ban.service")
-    machine.fail("systemctl --quiet is-active fail2ban.service")
-    machine.succeed("fail2ban-client ping")
-    machine.succeed("systemctl --quiet is-active fail2ban.service")
-
-    # Verify that jails referencing a filter by string name load properly
-    machine.succeed("fail2ban-client status custom-dropbear")
-    regexes = machine.succeed("fail2ban-client get custom-dropbear failregex")
-    t.assertIn("[0]:", regexes)
-
-    # Verify that filters with list values get serialized correctly
-    regexes = machine.succeed("fail2ban-client get custom-list failregex")
-    t.assertIn("|- [0]: ^.*custom auth failure 1 from <HOST>$", regexes)
-    t.assertIn("`- [1]: ^.*custom auth failure 2 from <HOST>$", regexes)
-
-    # Verify that custom filters are included in fail2ban.service restartTriggers
-    triggers_file = machine.succeed(
-        "systemctl cat fail2ban.service | sed -n 's/^X-Restart-Triggers=//p'"
-    ).strip()
-    triggers = machine.succeed(f"cat {triggers_file}")
-    custom_filter = machine.succeed("readlink -f /etc/fail2ban/filter.d/custom-list.conf").strip()
-    t.assertIn(custom_filter, triggers)
+    @polling_condition
+    def fail2ban_running():
+      machine.require_unit_state("fail2ban.service", "active")
+
+    with fail2ban_running:
+      with subtest("Verify reported versions"):
+        clientVersion = machine.succeed("fail2ban-client -V").rstrip()
+        t.assertEqual(clientVersion, "${pkgs.fail2ban.version}")
+        serverVersion = machine.succeed("fail2ban-server -V").rstrip()
+        t.assertEqual(serverVersion, "${pkgs.fail2ban.version}")
+
+      with subtest("Verify that fail2ban-client can communicate with the server"):
+        machine.succeed("fail2ban-client ping")
+        # Verify that the socket is reachable via the fail2ban group
+        machine.succeed("sudo -u nobody -g fail2ban fail2ban-client ping")
+
+      with subtest("Verify there is not ban and the port is reachable from the client"):
+        machine.succeed(f"test 0 -eq $(fail2ban-client get sshd banned {client_addr})")
+        client.succeed(f"nc -w3 -z {machine_addr} 22")
+
+      with subtest("Verify that banning works"):
+        # Cause authentication failure log entries (detach second command since ban may cause timeout).
+        client.fail(f"sshpass -p 'wrongpassword' ssh -o StrictHostKeyChecking=no {machine_addr}")
+        client.execute(f"sshpass -p 'wrongpassword' ssh -o StrictHostKeyChecking=no {machine_addr} >&2 &")
+        machine.wait_until_succeeds(f"test 1 -eq $(fail2ban-client get sshd banned {client_addr})")
+        client.fail(f"nc -w3 -z {machine_addr} 22")
+
+      with subtest("Verify that unbanning works"):
+        machine.succeed(f"fail2ban-client unban {client_addr}")
+        client.succeed(f"nc -w3 -z {machine_addr} 22")
+
+      with subtest("Verify that fail2ban-regex works"):
+        regex = r"^matching log entry: <HOST>$"
+        line = "matching log entry: 1.2.3.4"
+        matches = machine.succeed(f"fail2ban-regex -o matches '{line}' '{regex}'")
+        t.assertIn(line, matches)
+
+      with subtest("Verify that jails referencing a filter by string name load properly"):
+        machine.succeed("fail2ban-client status custom-dropbear")
+        regexes = machine.succeed("fail2ban-client get custom-dropbear failregex")
+        t.assertIn("[0]:", regexes)
+
+      with subtest("Verify that filters with list values get serialized correctly"):
+        regexes = machine.succeed("fail2ban-client get custom-list failregex")
+        t.assertIn("|- [0]: ^.*custom auth failure 1 from ", regexes)
+        t.assertIn("`- [1]: ^.*custom auth failure 2 from ", regexes)
+
+      with subtest("Verify that custom filters are included in fail2ban.service"):
+        triggers_file = machine.succeed(
+          "systemctl cat fail2ban.service | sed -n 's/^X-Restart-Triggers=//p'"
+        ).strip()
+        triggers = machine.succeed(f"cat {triggers_file}")
+        custom_filter = machine.succeed("readlink -f /etc/fail2ban/filter.d/nixos-custom-list.local").strip()
+        t.assertIn(custom_filter, triggers)
+
+    with subtest("Verify that socket activation works"):
+      machine.succeed("systemctl stop fail2ban.service")
+      machine.require_unit_state("fail2ban.service", "inactive")
+      machine.succeed("fail2ban-client ping")
+      machine.require_unit_state("fail2ban.service", "active")
   '';
 }
