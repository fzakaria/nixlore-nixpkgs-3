From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] fail2ban-dashboard: Add nixos test
Date: Thu, 31 Jul 2025 08:49:35 +0000
Message-ID: <429780.patch.07c67dd6b729@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780/commits/07c67dd6b729e455fcb0c479059abc532a1b4e32
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250731084935.KOj9iXqnUj0UQoFNRUXNMzGC7Ugnwevhl2_MyAId_F8@z>

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/fail2ban-dashboard.nix            | 27 +++++++++++++++++++
 .../by-name/fa/fail2ban-dashboard/package.nix |  3 +++
 3 files changed, 31 insertions(+)
 create mode 100644 nixos/tests/fail2ban-dashboard.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 02ed0d9ed077..4c05fd55c19b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -580,6 +580,7 @@ in
   };
   facter = runTest ./facter;
   fail2ban = runTest ./fail2ban.nix;
+  fail2ban-dashboard = runTest ./fail2ban-dashboard.nix;
   fakeroute = runTest ./fakeroute.nix;
   fancontrol = runTest ./fancontrol.nix;
   fanout = runTest ./fanout.nix;
diff --git a/nixos/tests/fail2ban-dashboard.nix b/nixos/tests/fail2ban-dashboard.nix
new file mode 100644
index 000000000000..3be055254db2
--- /dev/null
+++ b/nixos/tests/fail2ban-dashboard.nix
@@ -0,0 +1,27 @@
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
+      port = 5123;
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
+    machine.succeed("curl --fail http://localhost:5123")
+  '';
+}
diff --git a/pkgs/by-name/fa/fail2ban-dashboard/package.nix b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
index bcb942cc5501..f3ef0319b4f3 100644
--- a/pkgs/by-name/fa/fail2ban-dashboard/package.nix
+++ b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGo125Module,
   fetchFromGitHub,
+  nixosTests,
 }:
 
 buildGo125Module rec {
@@ -17,6 +18,8 @@ buildGo125Module rec {
 
   vendorHash = "sha256-HYCr0tZebhBE7jTB/ec1JZr4dT1WUsCjpdXN97r1Jes=";
 
+  passthru.tests.nixos = nixosTests.fail2ban-dashboard;
+
   meta = {
     description = "Web based dashboard for fail2ban";
     homepage = "https://github.com/webishdev/fail2ban-dashboard";
