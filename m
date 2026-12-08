From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/auto-upgrade: reject retries while rollback is pending
Date: Tue, 08 Dec 2026 20:18:55 +0000
Message-ID: <599560.patch.d89e44680fb9@nixpkgs.nixlore.dev>
In-Reply-To: <599560@nixpkgs.nixlore.dev>
References: <599560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599560/commits/d89e44680fb9deff42698e90739064fa0f650669
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3 Astra)
---
 nixos/modules/tasks/auto-upgrade.nix  | 17 ++++++++++----
 nixos/tests/auto-upgrade-rollback.nix | 33 +++++++++++++++++++++++++++
 2 files changed, 45 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 4630db55d8de..98438cc3ca2d 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -405,11 +405,21 @@ in
         in
         if cfg.rollback.enable then
           ''
+            activate_unit="nixos-upgrade-activate"
+            rollback_unit="nixos-upgrade-rollback"
+
+            # If the parent was stopped, the live system may still be awaiting
+            # verification. Let its guard finish before considering profile repair.
+            pending="$(${systemctl} list-units --no-legend --state=active,activating,deactivating \
+              "''${rollback_unit}.timer" "''${rollback_unit}.service" "''${activate_unit}.service")"
+            if [ -n "$pending" ]; then
+              echo "Previous NixOS upgrade is still awaiting verification or rollback" >&2
+              exit 1
+            fi
+
             prev="$(${readlink} -f /run/current-system)"
             tmpdir="$(${mktemp} -d /run/nixos-upgrade-rollback.XXXXXX)"
             state_file="$tmpdir/state"
-            activate_unit="nixos-upgrade-activate"
-            rollback_unit="nixos-upgrade-rollback"
             trap '${rm} -rf "$tmpdir"' EXIT
 
             # Stream build output to the journal; nixos-rebuild build
@@ -470,9 +480,6 @@ in
               disarm_rollback
             }
 
-            ${systemctl} stop "''${rollback_unit}.timer" "''${rollback_unit}.service" "''${activate_unit}.service" 2>/dev/null || true
-            ${systemctl} reset-failed "''${rollback_unit}.timer" "''${rollback_unit}.service" "''${activate_unit}.service" 2>/dev/null || true
-
             # Transient units live in /run/systemd/transient, so switch-to-configuration's
             # daemon-reload and unit reconciliation never cancel this guard timer.
             ${systemd-run} \
diff --git a/nixos/tests/auto-upgrade-rollback.nix b/nixos/tests/auto-upgrade-rollback.nix
index 2a15810ce947..7ea8342f17fc 100644
--- a/nixos/tests/auto-upgrade-rollback.nix
+++ b/nixos/tests/auto-upgrade-rollback.nix
@@ -43,6 +43,18 @@
 
       specialisation.target-v2.configuration = {
         environment.etc."upgrade-generation".text = lib.mkForce "v2";
+        system.autoUpgrade = {
+          allowReboot = true;
+          # Both bounds are exclusive, so no minute falls inside this window.
+          rebootWindow = {
+            lower = "00:00";
+            upper = "00:01";
+          };
+        };
+      };
+
+      specialisation.target-reboot.configuration = {
+        boot.initrd.systemd.contents."/etc/upgrade-generation".text = "v3";
       };
 
       # Activating this specialisation hangs inside switch-to-configuration
@@ -171,6 +183,17 @@
           assert_generation(prev, "v1")
           machine.fail("systemctl is-active nixos-upgrade-rollback.timer")
 
+      with subtest("A retry after cancellation cannot commit an unverified generation"):
+          machine.succeed("rm -f /run/health-check-seen /run/boot-attempts && printf hang > /run/health-check-mode")
+          machine.succeed("systemctl start --no-block nixos-upgrade.service")
+          machine.wait_until_succeeds("grep -qx v2 /run/health-check-seen", timeout=timedelta(seconds=15))
+          machine.succeed("systemctl stop nixos-upgrade.service")
+          machine.succeed("systemctl is-active nixos-upgrade-rollback.timer")
+          machine.fail("systemctl start nixos-upgrade.service")
+          machine.succeed("test ! -e /run/boot-attempts")
+          machine.wait_until_fails("systemctl is-active nixos-upgrade-rollback.timer", timeout=timedelta(seconds=20))
+          assert_generation(prev, "v1")
+
       with subtest("Hung activation triggers transient rollback timer"):
           write_upgrade_target(hung_target)
           machine.succeed("rm -f /run/health-check-seen /run/hung-activation-seen && printf pass > /run/health-check-mode")
@@ -239,5 +262,15 @@
           assert machine.succeed("cat /run/health-check-seen").strip() == "v2"
           assert_generation(target, "v2")
           machine.fail("systemctl is-active nixos-upgrade-rollback.timer")
+
+      with subtest("A changed initrd outside the reboot window only stages the boot generation"):
+          staged = machine.succeed(f"readlink -f {prev}/specialisation/target-reboot").strip()
+          write_upgrade_target(staged)
+          machine.succeed("rm -f /run/health-check-seen /run/boot-attempts && printf fail > /run/health-check-mode")
+          machine.succeed("systemctl start nixos-upgrade.service")
+          assert machine.succeed("readlink -f /run/current-system").strip() == target
+          assert machine.succeed("readlink -f /nix/var/nix/profiles/system").strip() == staged
+          assert machine.succeed("cat /run/boot-attempts").splitlines() == [staged]
+          machine.succeed("test ! -e /run/health-check-seen && test ! -e /run/systemd/shutdown/scheduled")
     '';
 }
