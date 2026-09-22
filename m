From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/tests/fail2ban: improve tests
Date: Tue, 22 Sep 2026 08:07:16 +0000
Message-ID: <565770.patch.45034a3bb57c@nixpkgs.nixlore.dev>
In-Reply-To: <565770@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770/commits/45034a3bb57ce31e6406d351ba6c905d9318812b
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use `subtest` to mark individual properties being checked
- use `polling_condition` to ensure that `fail2ban.service` keeps running
- replace `machine.succeed` with `machine.require_unit_state` to produce better messages
---
 nixos/tests/fail2ban.nix | 67 +++++++++++++++++++++-------------------
 1 file changed, 35 insertions(+), 32 deletions(-)

diff --git a/nixos/tests/fail2ban.nix b/nixos/tests/fail2ban.nix
index 2e2accb04e88..0d4934b3cecd 100644
--- a/nixos/tests/fail2ban.nix
+++ b/nixos/tests/fail2ban.nix
@@ -31,44 +31,47 @@
     client_addr = "2001:db8:1::1"
     machine_addr = "2001:db8:1::2"
 
-    # Verify that querying the version works
-    clientVersion = machine.succeed("fail2ban-client -V").rstrip()
-    t.assertEqual(clientVersion, "${pkgs.fail2ban.version}")
-    serverVersion = machine.succeed("fail2ban-server -V").rstrip()
-    t.assertEqual(serverVersion, "${pkgs.fail2ban.version}")
+    @polling_condition
+    def fail2ban_running():
+      machine.require_unit_state("fail2ban.service", "active")
 
-    # Verify that the socket is reachable via the fail2ban group
-    machine.succeed("sudo -u nobody -g fail2ban fail2ban-client ping")
+    with fail2ban_running:
+      with subtest("Verify reported versions"):
+        clientVersion = machine.succeed("fail2ban-client -V").rstrip()
+        t.assertEqual(clientVersion, "${pkgs.fail2ban.version}")
+        serverVersion = machine.succeed("fail2ban-server -V").rstrip()
+        t.assertEqual(serverVersion, "${pkgs.fail2ban.version}")
 
-    # Verify that fail2ban-client can communicate with the server
-    machine.succeed("fail2ban-client ping")
+      with subtest("Verify that fail2ban-client can communicate with the server"):
+        machine.succeed("fail2ban-client ping")
+        # Verify that the socket is reachable via the fail2ban group
+        machine.succeed("sudo -u nobody -g fail2ban fail2ban-client ping")
 
-    # Verify there is not ban and the port is reachable from the client.
-    machine.succeed(f"test 0 -eq $(fail2ban-client get sshd banned {client_addr})")
-    client.succeed(f"nc -w3 -z {machine_addr} 22")
+      with subtest("Verify there is not ban and the port is reachable from the client"):
+        machine.succeed(f"test 0 -eq $(fail2ban-client get sshd banned {client_addr})")
+        client.succeed(f"nc -w3 -z {machine_addr} 22")
 
-    # Cause authentication failure log entries (detach second command since ban may cause timeout).
-    client.fail(f"sshpass -p 'wrongpassword' ssh -o StrictHostKeyChecking=no {machine_addr}")
-    client.execute(f"sshpass -p 'wrongpassword' ssh -o StrictHostKeyChecking=no {machine_addr} >&2 &")
+      with subtest("Verify that banning works"):
+        # Cause authentication failure log entries (detach second command since ban may cause timeout).
+        client.fail(f"sshpass -p 'wrongpassword' ssh -o StrictHostKeyChecking=no {machine_addr}")
+        client.execute(f"sshpass -p 'wrongpassword' ssh -o StrictHostKeyChecking=no {machine_addr} >&2 &")
+        machine.wait_until_succeeds(f"test 1 -eq $(fail2ban-client get sshd banned {client_addr})")
+        client.fail(f"nc -w3 -z {machine_addr} 22")
 
-    # Verify there is a ban and the port is unreachable from the client.
-    machine.wait_until_succeeds(f"test 1 -eq $(fail2ban-client get sshd banned {client_addr})")
-    client.fail(f"nc -w3 -z {machine_addr} 22")
+      with subtest("Verify that unbanning works"):
+        machine.succeed(f"fail2ban-client unban {client_addr}")
+        client.succeed(f"nc -w3 -z {machine_addr} 22")
 
-    # Verify that unbanning works
-    machine.succeed(f"fail2ban-client unban {client_addr}")
-    client.succeed(f"nc -w3 -z {machine_addr} 22")
+      with subtest("Verify that fail2ban-regex works"):
+        regex = r"^matching log entry: <HOST>$"
+        line = "matching log entry: 1.2.3.4"
+        matches = machine.succeed(f"fail2ban-regex -o matches '{line}' '{regex}'")
+        t.assertIn(line, matches)
 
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
+    with subtest("Verify that socket activation works"):
+      machine.succeed("systemctl stop fail2ban.service")
+      machine.require_unit_state("fail2ban.service", "inactive")
+      machine.succeed("fail2ban-client ping")
+      machine.require_unit_state("fail2ban.service", "active")
   '';
 }
