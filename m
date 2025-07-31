From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] Update nixos/tests/fail2ban-dashboard.nix
Date: Thu, 31 Jul 2025 08:49:42 +0000
Message-ID: <429780.patch.d1f62d9269d4@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780/commits/d1f62d9269d4e1b92397e931f12dadbfa199b886
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/tests/fail2ban-dashboard.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/fail2ban-dashboard.nix b/nixos/tests/fail2ban-dashboard.nix
index 3be055254db2..8bac74ba57b1 100644
--- a/nixos/tests/fail2ban-dashboard.nix
+++ b/nixos/tests/fail2ban-dashboard.nix
@@ -10,7 +10,13 @@
 
     services.fail2ban-dashboard = {
       enable = true;
-      port = 5123;
+      authPasswordFile = pkgs.writeText "auth-password" "hunter2";
+      settings = {
+        address = "127.0.0.1:5123";
+        auth-user = "admin";
+        metrics = true;
+        metrics-address = "127.0.0.1:9101";
+      };
     };
 
     environment.systemPackages = [ pkgs.curl ];
@@ -22,6 +28,15 @@
     machine.wait_for_unit("fail2ban.service")
     machine.wait_for_unit("fail2ban-dashboard.service")
 
-    machine.succeed("curl --fail http://localhost:5123")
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
   '';
 }
