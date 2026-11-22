From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests.netbird: cover login and config changes on switch
Date: Sun, 22 Nov 2026 12:53:16 +0000
Message-ID: <591723.patch.ed54439da5d0@nixpkgs.nixlore.dev>
In-Reply-To: <591723@nixpkgs.nixlore.dev>
References: <591723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591723/commits/ed54439da5d01b0929c17d212436a14d652e7bc4
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 nixos/tests/netbird.nix | 80 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 79 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/netbird.nix b/nixos/tests/netbird.nix
index 2dae10e77017..affe380483df 100644
--- a/nixos/tests/netbird.nix
+++ b/nixos/tests/netbird.nix
@@ -1,4 +1,9 @@
-{ pkgs, lib, ... }:
+{
+  pkgs,
+  lib,
+  nodes,
+  ...
+}:
 {
   name = "netbird";
 
@@ -14,6 +19,36 @@
         ui.enable = true;
       };
     };
+
+    # no management server is reachable, so a login never succeeds;
+    # the specialisations only check what `switch` starts or restarts
+    switch = {
+      services.netbird.clients.test = {
+        port = 51818;
+        environment.NB_MANAGEMENT_URL = "http://127.0.0.1:1";
+      };
+
+      specialisation.login.configuration = {
+        services.netbird.clients.test.login = {
+          enable = true;
+          setupKeyFile = toString (pkgs.writeText "setup-key" "00000000-0000-0000-0000-000000000000");
+        };
+        # would otherwise keep `switch` waiting for the full timeout
+        systemd.services.netbird-test-login.serviceConfig.TimeoutStartSec = lib.mkForce "5s";
+      };
+
+      specialisation.login-without-key.configuration = {
+        services.netbird.clients.test.login = {
+          enable = true;
+          setupKeyFile = "/var/lib/setup-key-deployed-later";
+        };
+        systemd.services.netbird-test-login.serviceConfig.TimeoutStartSec = lib.mkForce "5s";
+      };
+
+      specialisation.config.configuration = {
+        services.netbird.clients.test.config.RosenpassEnabled = true;
+      };
+    };
   };
 
   /*
@@ -87,6 +122,49 @@
 
     for name in instances:
       wait_until_rcode(node, f"{name} status |& grep -C20 Disconnected", 0, retries=5)
+
+    toplevel = "${nodes.switch.system.build.toplevel}"
+
+    def switch_to(path):
+      # the login cannot succeed, so the switch may report a failed unit
+      switch.execute(f"{path}/bin/switch-to-configuration test")
+      switch.wait_for_unit("netbird-test.service")
+
+    def unit_property(unit, prop):
+      return switch.succeed(f"systemctl show --value --property={prop} {unit}").strip()
+
+    # switch only starts units wanted by targets that are already active
+    switch.wait_for_unit("multi-user.target")
+    switch.wait_for_unit("netbird-test.service")
+
+    def login_started():
+      return unit_property("netbird-test-login.service", "ExecMainStartTimestampMonotonic") not in ("", "0")
+
+    with subtest("switch skips the login while the setup key is missing"):
+      switch.succeed(f"{toplevel}/specialisation/login-without-key/bin/switch-to-configuration test")
+      assert unit_property("netbird-test-login.service", "ConditionResult") == "no"
+      assert not login_started()
+
+    with subtest("the next switch starts the login once the key is there"):
+      switch.succeed("echo 00000000-0000-0000-0000-000000000000 > /var/lib/setup-key-deployed-later")
+      switch_to(f"{toplevel}/specialisation/login-without-key")
+      assert login_started()
+
+    with subtest("switch starts a login enabled while the client runs"):
+      # start over: no login unit, and no result left from the subtests above
+      switch_to(toplevel)
+      switch.succeed("systemctl reset-failed")
+      switch.succeed("systemctl daemon-reload")
+      assert not login_started()
+      switch_to(f"{toplevel}/specialisation/login")
+      assert login_started()
+
+    with subtest("switch restarts the client when its config.d changes"):
+      switch_to(toplevel)
+      pid = unit_property("netbird-test.service", "MainPID")
+      switch_to(f"{toplevel}/specialisation/config")
+      assert unit_property("netbird-test.service", "MainPID") != pid
+      switch.succeed("grep -q '\"RosenpassEnabled\": *true' /var/lib/netbird-test/config.json")
   ''
   # The status used to turn into `NeedsLogin`, but recently started crashing instead.
   # leaving the snippets in here, in case some update goes back to the old behavior and can be tested again
