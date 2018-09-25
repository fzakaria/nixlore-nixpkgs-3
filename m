From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] added a test to ensure rsyslog is getting messages when appropriate
Date: Tue, 25 Sep 2018 01:11:18 +0000
Message-ID: <47306.patch.3f5933319c4b@nixpkgs.nixlore.dev>
In-Reply-To: <47306@nixpkgs.nixlore.dev>
References: <47306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47306/commits/3f5933319c4b6009a017d991199ef5cf71ee2fc6
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/rsyslogd.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 nixos/tests/rsyslogd.nix

diff --git a/nixos/tests/rsyslogd.nix b/nixos/tests/rsyslogd.nix
new file mode 100644
index 000000000000..cb31370fec7a
--- /dev/null
+++ b/nixos/tests/rsyslogd.nix
@@ -0,0 +1,27 @@
+import ./make-test.nix ({ pkgs, lib, ... }:
+{
+  name = "rsyslogd";
+  meta.maintainers = [ lib.maintainers.aanderse ];
+
+  nodes = {
+    machine1 =
+      { config, pkgs, ... }:
+      { services.rsyslogd.enable = true;
+        services.journald.forwardToSyslog = false;
+      };
+
+    machine2 =
+      { config, pkgs, ... }:
+      { services.rsyslogd.enable = true;
+      };
+  };
+
+  # ensure rsyslogd is receiving messages from journald if and only if setup to do so
+  testScript = ''
+    $machine1->waitForUnit("default.target");
+    $machine1->fail("test -f /var/log/messages");
+
+    $machine2->waitForUnit("default.target");
+    $machine2->succeed("test -f /var/log/messages");
+  '';
+})
