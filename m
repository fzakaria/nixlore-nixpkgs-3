From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] nixos/test-driver: only clean up vhost_vsock if it exists
Date: Thu, 24 Dec 2026 09:06:10 +0000
Message-ID: <606823.patch.58db54c5adb0@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/58db54c5adb06aa8cc681cb69f81c8022e37e004
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090610.cA5b18javIYmV-942tfGiyB7z7635ZhqSI1TjlOHGSM@z>

Closes #594099
---
 nixos/lib/test-driver/src/test_driver/driver.py      | 2 +-
 nixos/tests/nixos-test-driver/nspawn-interactive.nix | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 47ed6c1c0715..f6ae583c6c48 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -324,7 +324,7 @@ class Driver:
                 except Exception as e:
                     self.logger.error(f"Error during cleanup of vlan{vlan.nr}: {e}")
 
-            if self.config.enable_ssh_backdoor:
+            if self.config.enable_ssh_backdoor and self.config.vms:
                 try:
                     del self.vhost_vsock
                 except Exception as e:
diff --git a/nixos/tests/nixos-test-driver/nspawn-interactive.nix b/nixos/tests/nixos-test-driver/nspawn-interactive.nix
index f37faf5bb4b8..ef587dcfc2fa 100644
--- a/nixos/tests/nixos-test-driver/nspawn-interactive.nix
+++ b/nixos/tests/nixos-test-driver/nspawn-interactive.nix
@@ -15,6 +15,10 @@ in
   name = "nspawn-interactive";
   meta.teams = [ lib.teams.test-driver ];
 
+  # Make sure we don't regress on https://github.com/NixOS/nixpkgs/issues/594099,
+  # test-failure with sshBackdoor.enable=true and only container tests.
+  sshBackdoor.enable = true;
+
   containers.machine = {
     imports = [ ../common/x11.nix ];
     virtualisation.vlans = [ ];
