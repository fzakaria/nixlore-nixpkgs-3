From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/77] nixos/tests: tmpfiles switchable behaviour test
Date: Mon, 07 Dec 2026 12:52:16 +0000
Message-ID: <598753.patch.2ed8c21d25a4@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/2ed8c21d25a48f558fa71dcdff2d1806fa732d5b
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/tmpfiles.nix  | 28 ++++++++++++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 nixos/tests/tmpfiles.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5a752dc1ff57..39b8ca6050ac 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1935,6 +1935,7 @@ in
   tlsrouter = runTest ./tlsrouter.nix;
   tlsrpt = runTest ./tlsrpt.nix;
   tmate-ssh-server = runTest ./tmate-ssh-server.nix;
+  tmpfiles = runTest ./tmpfiles.nix;
   tomcat = runTest ./tomcat.nix;
   tor = runTest ./tor.nix;
   toxvpn = runTest ./toxvpn.nix;
diff --git a/nixos/tests/tmpfiles.nix b/nixos/tests/tmpfiles.nix
new file mode 100644
index 000000000000..472c2db7048c
--- /dev/null
+++ b/nixos/tests/tmpfiles.nix
@@ -0,0 +1,28 @@
+{ lib, ... }:
+{
+  name = "tmpfiles";
+
+  nodes.machine =
+    { ... }:
+    {
+      system.tmpfiles.seedfiles.enable = true;
+
+      systemd.tmpfiles.rules = [
+        "d /var/lib/tmpfiles-test 0755 root root - -"
+        "f /var/lib/tmpfiles-test/hello 0644 root root - hello-from-tmpfiles"
+      ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("systemctl is-active systemd-tmpfiles-setup.service")
+    machine.succeed("test -d /var/lib/tmpfiles-test")
+    machine.succeed("grep -q hello-from-tmpfiles /var/lib/tmpfiles-test/hello")
+
+    # resetup service is used by switch-to-configuration
+    machine.succeed("rm -rf /var/lib/tmpfiles-test")
+    machine.succeed("systemctl start systemd-tmpfiles-resetup.service")
+    machine.succeed("test -d /var/lib/tmpfiles-test")
+    machine.succeed("grep -q hello-from-tmpfiles /var/lib/tmpfiles-test/hello")
+  '';
+}
