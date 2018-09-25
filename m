From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] added a test to ensure rsyslog is receiving messages when expected
Date: Tue, 25 Sep 2018 01:11:20 +0000
Message-ID: <47306.patch.ea6d6d051d26@nixpkgs.nixlore.dev>
In-Reply-To: <47306@nixpkgs.nixlore.dev>
References: <47306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47306/commits/ea6d6d051d26c952b3587079d8df87e092ab1eaf
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/rsyslogd.nix | 42 +++++++++++++++++++++++++---------------
 1 file changed, 26 insertions(+), 16 deletions(-)

diff --git a/nixos/tests/rsyslogd.nix b/nixos/tests/rsyslogd.nix
index cb31370fec7a..4836419f0c2f 100644
--- a/nixos/tests/rsyslogd.nix
+++ b/nixos/tests/rsyslogd.nix
@@ -1,27 +1,37 @@
-import ./make-test.nix ({ pkgs, lib, ... }:
+{ system ? builtins.currentSystem }:
+
+with import ../lib/testing.nix { inherit system; };
 {
-  name = "rsyslogd";
-  meta.maintainers = [ lib.maintainers.aanderse ];
+  test1 = makeTest {
+    name = "rsyslogd-test1";
+    meta.maintainers = [ lib.maintainers.aanderse ];
 
-  nodes = {
-    machine1 =
+    machine =
       { config, pkgs, ... }:
       { services.rsyslogd.enable = true;
         services.journald.forwardToSyslog = false;
       };
 
-    machine2 =
+    # ensure rsyslogd isn't receiving messages from journald if explicitly disabled
+    testScript = ''
+      $machine->waitForUnit("default.target");
+      $machine->fail("test -f /var/log/messages");
+    '';
+  };
+
+  test2 = makeTest {
+    name = "rsyslogd-test2";
+    meta.maintainers = [ lib.maintainers.aanderse ];
+
+    machine =
       { config, pkgs, ... }:
       { services.rsyslogd.enable = true;
       };
-  };
-
-  # ensure rsyslogd is receiving messages from journald if and only if setup to do so
-  testScript = ''
-    $machine1->waitForUnit("default.target");
-    $machine1->fail("test -f /var/log/messages");
 
-    $machine2->waitForUnit("default.target");
-    $machine2->succeed("test -f /var/log/messages");
-  '';
-})
+    # ensure rsyslogd is receiving messages from journald
+    testScript = ''
+      $machine->waitForUnit("default.target");
+      $machine->succeed("test -f /var/log/messages");
+    '';
+  };
+}
