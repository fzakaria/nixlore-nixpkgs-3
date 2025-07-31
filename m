From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fail2ban-dashboard: Add nixos test
Date: Thu, 31 Jul 2025 08:49:34 +0000
Message-ID: <429780.patch.86a610e57de0@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780/commits/86a610e57de0509366681a6b694685449dca3cf9
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250731084934.ppYQ51pIr5ZJcnbJcwFTNjgGNv2DxpsqSHDPsW_Wy1U@z>

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/fail2ban-dashboard.nix            | 42 +++++++++++++++++++
 .../by-name/fa/fail2ban-dashboard/package.nix |  8 ++++
 3 files changed, 51 insertions(+)
 create mode 100644 nixos/tests/fail2ban-dashboard.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5a752dc1ff57..b19ef551be16 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -640,6 +640,7 @@ in
   extra-initrd = import ./extra-initrd.nix { inherit runTest; };
   facter = runTest ./facter;
   fail2ban = runTest ./fail2ban.nix;
+  fail2ban-dashboard = runTest ./fail2ban-dashboard.nix;
   fakeroute = runTest ./fakeroute.nix;
   falco = runTest ./falco.nix;
   fancontrol = runTest ./fancontrol.nix;
diff --git a/nixos/tests/fail2ban-dashboard.nix b/nixos/tests/fail2ban-dashboard.nix
new file mode 100644
index 000000000000..8bac74ba57b1
--- /dev/null
+++ b/nixos/tests/fail2ban-dashboard.nix
@@ -0,0 +1,42 @@
+{ pkgs, ... }:
+{
+  name = "fail2ban-dashboard";
+
+  nodes.machine = _: {
+    services.fail2ban = {
+      enable = true;
+      bantime-increment.enable = true;
+    };
+
+    services.fail2ban-dashboard = {
+      enable = true;
+      authPasswordFile = pkgs.writeText "auth-password" "hunter2";
+      settings = {
+        address = "127.0.0.1:5123";
+        auth-user = "admin";
+        metrics = true;
+        metrics-address = "127.0.0.1:9101";
+      };
+    };
+
+    environment.systemPackages = [ pkgs.curl ];
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("fail2ban.service")
+    machine.wait_for_unit("fail2ban-dashboard.service")
+
+    machine.wait_until_succeeds(
+        "journalctl -u fail2ban-dashboard --no-pager | grep -q 'fail2ban version found'"
+    )
+    machine.fail(
+        "journalctl -u fail2ban-dashboard --no-pager | grep -q 'Could not connect to fail2ban socket'"
+    )
+
+    machine.fail("curl --fail http://localhost:5123")
+    machine.succeed("curl --fail -u admin:hunter2 http://localhost:5123")
+    machine.succeed("curl --fail http://localhost:9101/metrics")
+  '';
+}
diff --git a/pkgs/by-name/fa/fail2ban-dashboard/package.nix b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
index 711b673d159c..80ba52a09411 100644
--- a/pkgs/by-name/fa/fail2ban-dashboard/package.nix
+++ b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGo127Module,
   fetchFromGitHub,
+  nixosTests,
 }:
 
 buildGo127Module rec {
@@ -17,6 +18,13 @@ buildGo127Module rec {
 
   vendorHash = "sha256-aCQ8KhoQ27pjjce5CpYNX4817EXDyDLCB+/1M0plQnc=";
 
+  ldflags = [
+    "-s"
+    "-X main.Version=${version}"
+  ];
+
+  passthru.tests.nixos = nixosTests.fail2ban-dashboard;
+
   meta = {
     description = "Web based dashboard for fail2ban";
     homepage = "https://github.com/webishdev/fail2ban-dashboard";
