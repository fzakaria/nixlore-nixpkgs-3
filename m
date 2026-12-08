From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/auto-upgrade: add live-switch automatic rollback
Date: Tue, 08 Dec 2026 20:18:54 +0000
Message-ID: <599560.patch.210bcb5e595f@nixpkgs.nixlore.dev>
In-Reply-To: <599560@nixpkgs.nixlore.dev>
References: <599560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599560/commits/210bcb5e595f9932bef791920d16c7fdbc9fca47
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208201854.sYXIXkEYRmoeCvDMpFy-9C7EixoNGyLnsbd7iTNI_Zw@z>

Assisted-by: Antigravity (Gemini 4 Neon)
Assisted-by: OpenCode (Muse Ember 1.1)
Assisted-by: Codex (GPT-6.3 Astra, GPT-6.2 Astra)
---
 nixos/modules/tasks/auto-upgrade.nix  | 290 ++++++++++++++++++++++----
 nixos/tests/all-tests.nix             |   1 +
 nixos/tests/auto-upgrade-rollback.nix | 243 +++++++++++++++++++++
 3 files changed, 496 insertions(+), 38 deletions(-)
 create mode 100644 nixos/tests/auto-upgrade-rollback.nix

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index a60fa6732406..4630db55d8de 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -6,7 +6,13 @@
 }:
 let
   cfg = config.system.autoUpgrade;
-
+  upgradeEnv =
+    config.nix.envVars
+    // {
+      inherit (config.environment.sessionVariables) NIX_PATH;
+      HOME = "/root";
+    }
+    // config.networking.proxy.envVars;
 in
 {
 
@@ -203,6 +209,60 @@ in
         '';
       };
 
+      rollback = lib.mkOption {
+        default = { };
+        description = ''
+          Configuration for automatic rollback of failed upgrades.
+        '';
+        type = lib.types.submodule {
+          options = {
+            enable = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = ''
+                Whether to enable automatic rollback of failed live upgrades.
+
+                When {option}`system.autoUpgrade.allowReboot` is enabled and a
+                kernel, initrd or kernel-modules change requires a reboot, the
+                upgrade commits the boot profile and reboots without running
+                the live-switch {option}`system.autoUpgrade.rollback.healthCheck`
+                or live-switch rollback.
+              '';
+            };
+
+            timeout = lib.mkOption {
+              type = lib.types.str;
+              default = "60s";
+              example = "5min";
+              description = ''
+                Time span to wait for live-switch activation and
+                {option}`system.autoUpgrade.rollback.healthCheck` to succeed
+                before automatically rolling back to the previous generation.
+
+                This value must be a time span in the format specified by
+                {manpage}`systemd.time(7)`.
+              '';
+            };
+
+            healthCheck = lib.mkOption {
+              type = lib.types.nullOr lib.types.lines;
+              default = null;
+              example = ''
+                systemctl is-system-running --wait
+                curl -fsS http://127.0.0.1:8080/healthz
+              '';
+              description = ''
+                Shell script run after activating the new generation to verify
+                system health before committing it to the system profile and
+                bootloader. Must exit with status 0 before
+                {option}`system.autoUpgrade.rollback.timeout` elapses,
+                otherwise the upgrade is rolled back to the previous generation.
+              '';
+            };
+          };
+        };
+      };
+
     };
 
   };
@@ -222,6 +282,12 @@ in
           The option 'system.autoUpgrade.runGarbageCollection = true' requires 'nix.enable = true'.
         '';
       }
+      {
+        assertion = (cfg.rollback.enable -> cfg.operation == "switch");
+        message = ''
+          The option 'system.autoUpgrade.rollback.enable = true' requires 'system.autoUpgrade.operation = "switch"'.
+        '';
+      }
     ];
 
     system.autoUpgrade.flags = (
@@ -249,13 +315,7 @@ in
 
       serviceConfig.Type = "oneshot";
 
-      environment =
-        config.nix.envVars
-        // {
-          inherit (config.environment.sessionVariables) NIX_PATH;
-          HOME = "/root";
-        }
-        // config.networking.proxy.envVars;
+      environment = upgradeEnv;
 
       path = with pkgs; [
         coreutils
@@ -271,49 +331,203 @@ in
         let
           nixos-rebuild = "${config.system.build.nixos-rebuild}/bin/nixos-rebuild";
           date = "${pkgs.coreutils}/bin/date";
+          ln = "${pkgs.coreutils}/bin/ln";
+          mktemp = "${pkgs.coreutils}/bin/mktemp";
           readlink = "${pkgs.coreutils}/bin/readlink";
+          rm = "${pkgs.coreutils}/bin/rm";
           shutdown = "${config.systemd.package}/bin/shutdown";
+          systemctl = "${config.systemd.package}/bin/systemctl";
+          systemd-run = "${config.systemd.package}/bin/systemd-run";
           upgradeFlag = lib.optional (cfg.channel == null && cfg.upgrade) "--upgrade";
-        in
-        if cfg.allowReboot then
-          ''
-            ${nixos-rebuild} boot ${toString (cfg.flags ++ upgradeFlag)}
-            booted="$(${readlink} /run/booted-system/{initrd,kernel,kernel-modules})"
-            built="$(${readlink} /nix/var/nix/profiles/system/{initrd,kernel,kernel-modules})"
 
-            ${lib.optionalString (cfg.rebootWindow != null) ''
-              current_time="$(${date} +%H:%M)"
+          activateEnvFlags = lib.concatMapStringsSep " " (name: "-E ${lib.escapeShellArg name}") (
+            [
+              "PATH"
+              "LOCALE_ARCHIVE"
+            ]
+            ++ builtins.attrNames upgradeEnv
+          );
 
-              lower="${cfg.rebootWindow.lower}"
-              upper="${cfg.rebootWindow.upper}"
+          bootedKernelTriple = ''
+            booted_kernel="$(${readlink} /run/booted-system/{initrd,kernel,kernel-modules})"
+          '';
 
-              if [[ "''${lower}" < "''${upper}" ]]; then
-                if [[ "''${current_time}" > "''${lower}" ]] && \
-                   [[ "''${current_time}" < "''${upper}" ]]; then
-                  do_reboot="true"
-                else
-                  do_reboot="false"
+          reboot = ''
+            ${lib.optionalString (cfg.rebootWindow != null) (
+              let
+                inherit (cfg.rebootWindow) lower upper;
+                # A window crossing midnight includes either side of midnight.
+                op = if lower < upper then "&&" else "||";
+              in
+              ''
+                now="$(${date} +%H:%M)"
+                if ! [[ "$now" > "${lower}" ${op} "$now" < "${upper}" ]]; then
+                  echo "Outside of configured reboot window, skipping."
+                  exit 0
                 fi
-              else
-                # lower > upper, so we are crossing midnight (e.g. lower=23h, upper=6h)
-                # we want to reboot if cur > 23h or cur < 6h
-                if [[ "''${current_time}" < "''${upper}" ]] || \
-                   [[ "''${current_time}" > "''${lower}" ]]; then
-                  do_reboot="true"
-                else
-                  do_reboot="false"
+              ''
+            )}
+            ${shutdown} -r +1
+          '';
+
+          activateScript = pkgs.writeShellScript "nixos-upgrade-activate" ''
+            set -e
+            # Rollback may have run before systemd started this unit.
+            if [ -L "$2" ]; then
+              exit 1
+            fi
+            "$1/bin/switch-to-configuration" test
+            ${lib.optionalString (cfg.rollback.healthCheck != null) ''
+              set --
+              export PATH="$PATH:/run/current-system/sw/bin"
+              ${cfg.rollback.healthCheck}
+            ''}
+          '';
+
+          rollbackHelper = pkgs.writeShellScript "nixos-upgrade-rollback" ''
+            set -e
+            prev="$1"
+            state_file="$2"
+            activate_unit="$3"
+
+            # Symlink creation publishes the entire decision atomically.
+            if ! ${ln} -sT rollback "$state_file" 2>/dev/null; then
+              exit 0
+            fi
+
+            echo "NixOS upgrade rollback triggered; reverting to $prev" >&2
+            # Stopping the isolated activation unit lets systemd quiesce its
+            # entire cgroup (SIGTERM -> SIGKILL) and release the activation
+            # lock before reverting.
+            ${systemctl} stop "''${activate_unit}.service" 2>/dev/null || true
+            "$prev/bin/switch-to-configuration" test
+          '';
+        in
+        if cfg.rollback.enable then
+          ''
+            prev="$(${readlink} -f /run/current-system)"
+            tmpdir="$(${mktemp} -d /run/nixos-upgrade-rollback.XXXXXX)"
+            state_file="$tmpdir/state"
+            activate_unit="nixos-upgrade-activate"
+            rollback_unit="nixos-upgrade-rollback"
+            trap '${rm} -rf "$tmpdir"' EXIT
+
+            # Stream build output to the journal; nixos-rebuild build
+            # leaves its result as $tmpdir/result.
+            (cd "$tmpdir" && ${nixos-rebuild} build ${toString (cfg.flags ++ upgradeFlag)})
+            if [ ! -L "$tmpdir/result" ]; then
+              echo "nixos-rebuild build did not produce $tmpdir/result" >&2
+              exit 1
+            fi
+            built="$(${readlink} -f "$tmpdir/result")"
+
+            if [ -z "$built" ] || [ ! -x "$built/bin/switch-to-configuration" ]; then
+              echo "Failed to determine built system closure: '$built'" >&2
+              exit 1
+            fi
+
+            # A staged boot generation can differ from the live one.
+            profile_current="$(${readlink} -f /nix/var/nix/profiles/system 2>/dev/null || true)"
+            install_boot_generation() {
+              if ! ${nixos-rebuild} boot --store-path "$built"; then
+                if [ -x "$profile_current/bin/switch-to-configuration" ]; then
+                  ${nixos-rebuild} boot --store-path "$profile_current" ||
+                    echo "Failed to restore previous boot configuration" >&2
                 fi
+                return 1
+              fi
+            }
+
+            ${lib.optionalString cfg.allowReboot ''
+              ${bootedKernelTriple}
+              built_kernel="$(${readlink} "$built"/{initrd,kernel,kernel-modules})"
+
+              if [ "$booted_kernel" != "$built_kernel" ]; then
+                install_boot_generation || exit 1
+                ${reboot}
+                exit 0
               fi
             ''}
 
-            if [ "''${booted}" = "''${built}" ]; then
+            if [ "$built" = "$prev" ]; then
+              if [ "$profile_current" != "$built" ]; then
+                echo "Live system is $built but system profile is '$profile_current'; repairing profile and bootloader." >&2
+                install_boot_generation || exit 1
+              fi
+              exit 0
+            fi
+
+            disarm_rollback() {
+              ${systemctl} stop "''${rollback_unit}.timer" 2>/dev/null || true
+              trap '${rm} -rf "$tmpdir"' EXIT
+            }
+
+            run_rollback() {
+              # Start the oneshot rollback unit before stopping its timer so
+              # --collect cannot unload it early; if the timer already fired,
+              # systemctl start joins and waits for the in-flight rollback.
+              ${systemctl} start "''${rollback_unit}.service" || true
+              disarm_rollback
+            }
+
+            ${systemctl} stop "''${rollback_unit}.timer" "''${rollback_unit}.service" "''${activate_unit}.service" 2>/dev/null || true
+            ${systemctl} reset-failed "''${rollback_unit}.timer" "''${rollback_unit}.service" "''${activate_unit}.service" 2>/dev/null || true
+
+            # Transient units live in /run/systemd/transient, so switch-to-configuration's
+            # daemon-reload and unit reconciliation never cancel this guard timer.
+            ${systemd-run} \
+              --on-active=${lib.escapeShellArg cfg.rollback.timeout} \
+              --timer-property=AccuracySec=1s \
+              --service-type=oneshot \
+              --unit="$rollback_unit" \
+              --collect \
+              --description="Automatic rollback of NixOS upgrade" \
+              -- ${rollbackHelper} "$prev" "$state_file" "$activate_unit"
+
+            # Once armed, the timer unit needs the claim directory even if
+            # this script exits unexpectedly.
+            trap - EXIT
+
+            if ! ${systemd-run} \
+              --wait \
+              --pipe \
+              --quiet \
+              --collect \
+              --service-type=exec \
+              --unit="$activate_unit" \
+              --property=TimeoutStopSec=5s \
+              --description="Activation and health check for NixOS upgrade" \
+              ${activateEnvFlags} \
+              -- ${activateScript} "$built" "$state_file"; then
+              echo "Upgrade activation or health check failed for $built; rolling back to $prev" >&2
+              run_rollback
+              exit 1
+            fi
+
+            if ! ${ln} -sT commit "$state_file" 2>/dev/null; then
+              echo "Rollback timer already triggered before upgrade could commit." >&2
+              run_rollback
+              exit 1
+            fi
+
+            disarm_rollback
+            if ! install_boot_generation; then
+              echo "Commit of $built failed; rolling back live system to $prev" >&2
+              "$prev/bin/switch-to-configuration" test ||
+                echo "Warning: live rollback to $prev failed during commit compensation" >&2
+              exit 1
+            fi
+          ''
+        else if cfg.allowReboot then
+          ''
+            ${nixos-rebuild} boot ${toString (cfg.flags ++ upgradeFlag)}
+            ${bootedKernelTriple}
+            built_kernel="$(${readlink} /nix/var/nix/profiles/system/{initrd,kernel,kernel-modules})"
+
+            if [ "$booted_kernel" = "$built_kernel" ]; then
               ${nixos-rebuild} ${cfg.operation} ${toString cfg.flags}
-            ${lib.optionalString (cfg.rebootWindow != null) ''
-              elif [ "''${do_reboot}" != true ]; then
-                echo "Outside of configured reboot window, skipping."
-            ''}
             else
-              ${shutdown} -r +1
+              ${reboot}
             fi
           ''
         else
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af6ef0de25b8..04e5ce08ef8e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -312,6 +312,7 @@ in
   auth-mysql = runTest ./auth-mysql.nix;
   authelia = runTest ./authelia.nix;
   auto-cpufreq = runTest ./auto-cpufreq.nix;
+  auto-upgrade-rollback = runTest ./auto-upgrade-rollback.nix;
   autobrr = runTest ./autobrr.nix;
   autofs = runTest ./autofs.nix;
   autopush-rs = runTest ./autopush-rs.nix;
diff --git a/nixos/tests/auto-upgrade-rollback.nix b/nixos/tests/auto-upgrade-rollback.nix
new file mode 100644
index 000000000000..2a15810ce947
--- /dev/null
+++ b/nixos/tests/auto-upgrade-rollback.nix
@@ -0,0 +1,243 @@
+{ pkgs, ... }:
+{
+  name = "auto-upgrade-rollback";
+
+  nodes.machine =
+    {
+      lib,
+      pkgs,
+      ...
+    }:
+    {
+      nix = {
+        enable = true;
+        settings = {
+          sandbox = false;
+          substituters = lib.mkForce [ ];
+          hashed-mirrors = null;
+          connect-timeout = 1;
+        };
+      };
+
+      system.switch.enable = true;
+
+      system.activationScripts.failRecovery.text = ''
+        if [ -e /run/fail-recovery ]; then
+          echo attempted > /run/recovery-seen
+          false
+        fi
+      '';
+
+      # The direct-boot VM has no BIOS embedding area. Exercise GRUB menu
+      # regeneration without installing boot code on the root filesystem.
+      boot.loader.grub.devices = lib.mkForce [ "nodev" ];
+      boot.loader.grub.extraInstallCommands = ''
+        echo "$1" >> /run/boot-attempts
+        if [ -e /run/fail-boot-once ]; then
+          ${pkgs.coreutils}/bin/rm /run/fail-boot-once
+          exit 1
+        fi
+      '';
+
+      environment.etc."upgrade-generation".text = "v1";
+
+      specialisation.target-v2.configuration = {
+        environment.etc."upgrade-generation".text = lib.mkForce "v2";
+      };
+
+      # Activating this specialisation hangs inside switch-to-configuration
+      # (holding the activation lock), unlike a hung health check which
+      # only hangs after activation has completed and released the lock.
+      specialisation.target-v2-hung.configuration = {
+        environment.etc."upgrade-generation".text = lib.mkForce "v2";
+        system.activationScripts.hungActivation.text = ''
+          trap "" TERM
+          echo "$BASHPID" > /run/hung-pid
+          printf hung > /run/hung-activation-seen
+          ${pkgs.coreutils}/bin/sleep 60
+        '';
+      };
+
+      system.autoUpgrade = {
+        enable = true;
+        upgrade = false;
+        persistent = false;
+        dates = "yearly";
+        flags = [
+          "--file"
+          "/run/upgrade-target.nix"
+        ];
+        rollback = {
+          enable = true;
+          timeout = "5s";
+          healthCheck = ''
+            test "$#" -eq 0
+            cat /etc/upgrade-generation > /run/health-check-seen
+            mode="$(cat /run/health-check-mode 2>/dev/null || echo pass)"
+            case "$mode" in
+              pass)
+                test "$(cat /etc/upgrade-generation)" = "v2"
+                ;;
+              fail)
+                exit 1
+                ;;
+              fail-recovery)
+                touch /run/fail-recovery
+                sleep 60
+                ;;
+              hang)
+                sleep 60
+                ;;
+              *)
+                exit 2
+                ;;
+            esac
+          '';
+        };
+      };
+
+      system.extraDependencies = [
+        pkgs.bash
+        pkgs.coreutils
+      ];
+
+      # The upgrade service builds the fixture target with nix-build inside
+      # the VM, so the store must be writable and the VM needs enough memory
+      # for the daemon (mirrors nixos-rebuild-store-path).
+      virtualisation = {
+        cores = 2;
+        memorySize = 4096;
+        writableStore = true;
+      };
+    };
+
+  testScript =
+    let
+      ln = "${pkgs.coreutils}/bin/ln";
+    in
+    ''
+      from datetime import timedelta
+
+      machine.start()
+      machine.wait_for_unit("multi-user.target")
+
+      prev = machine.succeed("readlink -f /run/current-system").strip()
+      target = machine.succeed("readlink -f /run/current-system/specialisation/target-v2").strip()
+      hung_target = machine.succeed("readlink -f /run/current-system/specialisation/target-v2-hung").strip()
+      assert prev != target, f"Expected distinct closures, both were {prev}"
+      assert hung_target != prev and hung_target != target, "Expected distinct hung-activation closure"
+
+      # Seed the system profile so we can verify whether upgrades mutate it.
+      machine.succeed(f"nix-env -p /nix/var/nix/profiles/system --set {prev}")
+
+      # Point nixos-rebuild build at the given closure via a fast local
+      # derivation, and pre-build it so the upgrade service's nix-build is
+      # a lookup of a valid output rather than a fresh in-service build.
+      def write_upgrade_target(closure):
+          machine.succeed(
+              f"""cat > /run/upgrade-target.nix <<'EOF'
+      {{
+        config.system.build.toplevel = derivation {{
+          name = "nixos-system-target-v2";
+          system = builtins.currentSystem;
+          builder = "/bin/sh";
+          args = [ "-c" "${ln} -s {closure} $out" ];
+          target = builtins.storePath "{closure}";
+          ln = builtins.storePath "${ln}";
+        }};
+      }}
+      EOF"""
+          )
+          machine.succeed("nix-build /run/upgrade-target.nix --attr config.system.build.toplevel --no-out-link")
+
+      def assert_generation(closure, version):
+          assert machine.succeed("readlink -f /run/current-system").strip() == closure
+          assert machine.succeed("cat /etc/upgrade-generation").strip() == version
+          assert machine.succeed("readlink -f /nix/var/nix/profiles/system").strip() == closure
+
+      write_upgrade_target(target)
+
+      with subtest("Failing healthCheck reverts to previous generation"):
+          machine.succeed("rm -f /run/health-check-seen && printf fail > /run/health-check-mode")
+          machine.fail("systemctl start nixos-upgrade.service")
+          assert machine.succeed("cat /run/health-check-seen").strip() == "v2"
+          assert_generation(prev, "v1")
+          machine.fail("systemctl is-active nixos-upgrade-rollback.timer")
+
+      with subtest("Hung healthCheck triggers transient rollback timer"):
+          machine.succeed("rm -f /run/health-check-seen && printf hang > /run/health-check-mode")
+          machine.fail("systemctl start nixos-upgrade.service")
+          assert machine.succeed("cat /run/health-check-seen").strip() == "v2"
+          assert_generation(prev, "v1")
+          machine.fail("systemctl is-active nixos-upgrade-rollback.timer")
+
+      with subtest("Hung activation triggers transient rollback timer"):
+          write_upgrade_target(hung_target)
+          machine.succeed("rm -f /run/health-check-seen /run/hung-activation-seen && printf pass > /run/health-check-mode")
+          machine.fail("systemctl start nixos-upgrade.service")
+          assert machine.succeed("cat /run/hung-activation-seen").strip() == "hung"
+          machine.fail("test -f /run/health-check-seen")
+          machine.fail("kill -0 $(cat /run/hung-pid)")
+          assert_generation(prev, "v1")
+          machine.fail("systemctl is-active nixos-upgrade-rollback.timer")
+          write_upgrade_target(target)
+
+      with subtest("Failed timer rollback releases the upgrade job"):
+          machine.succeed("printf fail-recovery > /run/health-check-mode")
+          machine.fail("systemctl start nixos-upgrade.service", timeout=timedelta(seconds=30))
+          machine.succeed("test -s /run/recovery-seen && rm /run/fail-recovery")
+          machine.succeed("systemctl is-failed nixos-upgrade.service")
+          machine.succeed(f"{prev}/bin/switch-to-configuration test")
+
+      with subtest("Boot failure restores the previous boot entry and live system"):
+          machine.succeed("printf pass > /run/health-check-mode && rm -f /run/boot-attempts && touch /run/fail-boot-once")
+          machine.fail("systemctl start nixos-upgrade.service")
+          assert machine.succeed("cat /run/boot-attempts").splitlines() == [target, prev]
+          assert_generation(prev, "v1")
+
+      with subtest("Passing healthCheck commits the new generation"):
+          machine.succeed("rm -f /run/health-check-seen && printf pass > /run/health-check-mode")
+          machine.succeed("systemctl start nixos-upgrade.service")
+          assert machine.succeed("cat /run/health-check-seen").strip() == "v2"
+          assert_generation(target, "v2")
+          machine.fail("systemctl is-active nixos-upgrade-rollback.timer")
+
+      with subtest("No-op repairs inconsistent system profile"):
+          machine.succeed("rm -f /run/health-check-seen")
+          machine.succeed(f"nix-env -p /nix/var/nix/profiles/system --set {prev}")
+          machine.succeed("touch /run/fail-boot-once")
+          machine.fail("systemctl start nixos-upgrade.service")
+          assert machine.succeed("readlink -f /nix/var/nix/profiles/system").strip() == prev
+          machine.succeed("systemctl start nixos-upgrade.service")
+          machine.fail("test -f /run/health-check-seen")
+          assert_generation(target, "v2")
+
+      with subtest("No-op when already running the target generation"):
+          machine.succeed("rm -f /run/health-check-seen /run/boot-attempts")
+          machine.succeed("systemctl start nixos-upgrade.service")
+          machine.succeed("test ! -e /run/health-check-seen && test ! -e /run/boot-attempts")
+          assert_generation(target, "v2")
+
+      with subtest("Profile commit failure reverts live system and recovers"):
+          machine.succeed(f"{prev}/bin/switch-to-configuration test")
+          machine.succeed(f"nix-env -p /nix/var/nix/profiles/system --set {prev}")
+          assert machine.succeed("readlink -f /run/current-system").strip() == prev
+          assert machine.succeed("cat /etc/upgrade-generation").strip() == "v1"
+          # Break the profile path so the commit-time nix-env update fails
+          # after activation and the health check have succeeded.
+          machine.succeed("rm -rf /nix/var/nix/profiles/system && touch /nix/var/nix/profiles/system")
+          machine.succeed("rm -f /run/health-check-seen && printf pass > /run/health-check-mode")
+          machine.fail("systemctl start nixos-upgrade.service")
+          assert machine.succeed("cat /run/health-check-seen").strip() == "v2"
+          assert machine.succeed("readlink -f /run/current-system").strip() == prev
+          assert machine.succeed("cat /etc/upgrade-generation").strip() == "v1"
+          # Repair the fixture and rerun: the upgrade is redone and commits
+          # instead of a later run falsely no-op succeeding.
+          machine.succeed(f"rm -f /nix/var/nix/profiles/system && nix-env -p /nix/var/nix/profiles/system --set {prev}")
+          machine.succeed("rm -f /run/health-check-seen && printf pass > /run/health-check-mode")
+          machine.succeed("systemctl start nixos-upgrade.service")
+          assert machine.succeed("cat /run/health-check-seen").strip() == "v2"
+          assert_generation(target, "v2")
+          machine.fail("systemctl is-active nixos-upgrade-rollback.timer")
+    '';
+}
