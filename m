From: "lennart" <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] nixos/tests: add test for journald namespaces
Date: Thu, 31 Dec 2026 11:25:32 +0000
Message-ID: <609787.patch.8785d5cc3f6f@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/8785d5cc3f6f85a9333b59ff4b95cf7422c19c82
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112532.bLhD4skdHU_q1VT7SVixg_p0pP7_7VZt6VCEBf6Swkg@z>

Assisted-by: Claude (claude-opus-5-5)
---
 nixos/tests/systemd-journal.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/tests/systemd-journal.nix b/nixos/tests/systemd-journal.nix
index 38b86b82948c..db21b65e1987 100644
--- a/nixos/tests/systemd-journal.nix
+++ b/nixos/tests/systemd-journal.nix
@@ -18,6 +18,16 @@
     services.journald.settings.Journal.Audit = lib.mkDefault true;
     security.audit.enable = true;
   };
+  nodes.namespaced = {
+    services.journald.namespaces.namespace-test.settings.Journal.Storage = "volatile";
+    systemd.services.log-for-namespace-test = {
+      serviceConfig = {
+        Type = "oneshot";
+        LogNamespace = "namespace-test";
+        ExecStart = "${pkgs.coreutils}/bin/echo hello-from-namespace-test";
+      };
+    };
+  };
   nodes.containerCheck = {
     containers.c1 = {
       autoStart = true;
@@ -56,6 +66,19 @@
       journaldAudit.fail("grep 'unit=systemd-journald' /var/log/audit/audit.log")
 
 
+    with subtest("journal namespaces"):
+      namespaced.wait_for_unit("multi-user.target")
+      namespaced.succeed("grep -Fx 'Storage=volatile' /etc/systemd/journald@namespace-test.conf")
+      namespaced.systemctl("start log-for-namespace-test.service")
+      namespaced.wait_until_succeeds("journalctl --namespace=namespace-test --grep=hello-from-namespace-test")
+      namespaced.succeed("systemctl is-active systemd-journald@namespace-test.service")
+      # volatile storage lands under /run, not /var
+      namespaced.succeed("find /run/log/journal/$(cat /etc/machine-id).namespace-test -name '*.journal' | grep -q .")
+      namespaced.fail("find /var/log/journal/$(cat /etc/machine-id).namespace-test -name '*.journal' | grep -q .")
+      # the default namespace must not see it
+      namespaced.fail("journalctl --grep=hello-from-namespace-test")
+
+
     with subtest("container systemd-journald-audit not running"):
       containerCheck.wait_for_unit("multi-user.target");
       containerCheck.wait_until_succeeds("systemctl -M c1 is-active default.target");
