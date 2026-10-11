From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/btrfs: ensure maintainance operations run sequentially per filesystem
Date: Sun, 11 Oct 2026 00:17:34 +0000
Message-ID: <572642.patch.086fa9554c06@nixpkgs.nixlore.dev>
In-Reply-To: <572642@nixpkgs.nixlore.dev>
References: <572642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572642/commits/086fa9554c06f25192d60c00cf18484cb0666677
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents them from competing for resources.
---
 nixos/modules/tasks/filesystems/btrfs.nix | 220 +++++++++++-----------
 nixos/tests/btrfs.nix                     | 175 +++++++++++++++++
 2 files changed, 289 insertions(+), 106 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
index 9ff97971da35..b011db4c8b19 100644
--- a/nixos/modules/tasks/filesystems/btrfs.nix
+++ b/nixos/modules/tasks/filesystems/btrfs.nix
@@ -21,19 +21,23 @@ let
     mapAttrsToList
     foldl'
     getExe
+    getExe'
     escape
     versionAtLeast
     versionOlder
     isInt
     filter
     concatLists
+    optionalAttrs
+    escapeShellArg
     ;
 
   inInitrd = config.boot.initrd.supportedFilesystems.btrfs or false;
   inSystem = config.boot.supportedFilesystems.btrfs or false;
 
-  cfgBalance = config.services.btrfs.autoBalance;
-  cfgScrub = config.services.btrfs.autoScrub;
+  cfg = config.services.btrfs;
+  cfgBalance = cfg.autoBalance;
+  cfgScrub = cfg.autoScrub;
 
   enableAutoBalance = cfgBalance.enable;
   enableAutoScrub = cfgScrub.enable;
@@ -89,6 +93,59 @@ let
         }) (filterAttrs (name: fs: fs.fsType == "btrfs") config.fileSystems)
       )
     );
+
+  btrfsCmd = getExe pkgs.btrfs-progs;
+  btrfsStartCmd =
+    if cfg.allowConcurrency then
+      btrfsCmd
+    else
+      getExe (
+        pkgs.writeShellApplication {
+          name = "btrfs-locked";
+          text = ''
+            FS="''${*: -1}"
+            UUID="$(${escapeShellArg btrfsCmd} filesystem show "$FS" \
+              | ${getExe pkgs.gnused} -n -e '/uuid:/ {s/^.*uuid: //;p }')"
+            LOCKFILE="$RUNTIME_DIRECTORY/maintainance-$UUID.lock"
+            echo "Acquiring lock on $LOCKFILE..."
+            exec ${escapeShellArg (getExe' pkgs.util-linux "flock")} -x --no-fork --verbose "$LOCKFILE" \
+              ${escapeShellArg btrfsCmd} "$@"
+          '';
+        }
+      );
+  btrfsCancelCmd =
+    pkgs.writers.writePython3 "btrfs-maybe-cancel"
+      {
+        flakeIgnore = [
+          # `btrfsCmd` may exceed 80-character line length for some platforms
+          "E501"
+        ];
+      }
+      ''
+        import subprocess
+        import sys
+
+        btrfs = "${escape [ "\"" "\\" ] btrfsCmd}"
+        result = subprocess.run(
+            [btrfs] + sys.argv[1:],
+            stderr=subprocess.PIPE,
+            check=False,
+            shell=False
+        )
+
+        # ignore errors if there was no running scrub or balance to cancel
+        if result.returncode == 2:
+            sys.exit(0)
+
+        sys.stderr.buffer.write(result.stderr)
+        sys.exit(result.returncode)
+      '';
+
+  additionalServiceConfig = optionalAttrs (!cfg.allowConcurrency) {
+    # contains the lockfiles, which are used by all services
+    RuntimeDirectory = "btrfs";
+    RuntimeDirectoryPreserve = true;
+  };
 in
 
 {
@@ -97,6 +154,10 @@ in
   ];
 
   options = {
+    services.btrfs.allowConcurrency = mkEnableOption ''
+      the concurrent execution of btrfs maintainance operations for the same filesystem
+    '';
+
     services.btrfs.autoBalance = {
       enable = mkEnableOption "regular btrfs balance";
 
@@ -336,68 +397,38 @@ in
 
         unitConfig.RequiresMountsFor = "%f";
 
-        serviceConfig =
-          let
-            btrfsCmd = getExe pkgs.btrfs-progs;
-            btrfsCancelCmd =
-              pkgs.writers.writePython3 "btrfs-balance-maybe-cancel"
-                {
-                  flakeIgnore = [
-                    # `btrfsCmd` may exceed 80-character line length for some platforms
-                    "E501"
-                  ];
-                }
-                ''
-                  import subprocess
-                  import sys
-
-                  btrfs = "${escape [ "\"" "\\" ] btrfsCmd}"
-                  result = subprocess.run(
-                      [btrfs, "balance", "cancel"] + sys.argv[1:],
-                      stderr=subprocess.PIPE,
-                      check=False,
-                      shell=False
-                  )
-
-                  # ignore errors if there was no running balance to cancel
-                  if result.returncode == 2:
-                      sys.exit(0)
-
-                  sys.stderr.buffer.write(result.stderr)
-                  sys.exit(result.returncode)
-                '';
-            additionalBalanceArgs =
-              let
-                mkArg =
-                  option: optionals (cfgBalance.${option} != null) [ "-${option}=${toString cfgBalance.${option}}" ];
-              in
-              concatLists (
-                map mkArg [
-                  "dusage"
-                  "musage"
-                  "dlimit"
-                  "mlimit"
-                ]
-              );
-          in
+        serviceConfig = mkMerge [
           {
             # simple and not oneshot, otherwise ExecStop is not used
             Type = "simple";
             Nice = 19;
             CPUSchedulingPolicy = "idle";
             IOSchedulingClass = "idle";
-            ExecStart = "${
-              utils.escapeSystemdExecArgs (
-                [
-                  btrfsCmd
-                  "balance"
-                  "start"
-                ]
-                ++ additionalBalanceArgs
-              )
-            } %f";
+            ExecStart =
+              let
+                mkArg =
+                  option: optionals (cfgBalance.${option} != null) [ "-${option}=${toString cfgBalance.${option}}" ];
+                additionalBalanceArgs = concatLists (
+                  map mkArg [
+                    "dusage"
+                    "musage"
+                    "dlimit"
+                    "mlimit"
+                  ]
+                );
+              in
+              "${
+                utils.escapeSystemdExecArgs (
+                  [
+                    btrfsStartCmd
+                    "balance"
+                    "start"
+                  ]
+                  ++ additionalBalanceArgs
+                )
+              } %f";
             # if the service is stopped before balance end, cancel it
-            ExecStop = "${utils.escapeSystemdExecArg btrfsCancelCmd} %f";
+            ExecStop = "${utils.escapeSystemdExecArg btrfsCancelCmd} balance cancel %f";
             # hardening
             # required for starting/cancelling the balance operation
             CapabilityBoundingSet = [
@@ -429,7 +460,9 @@ in
             SystemCallArchitectures = "native";
             SystemCallErrorNumber = "EPERM";
             # no User= since the balance operation fails when started by a user different from root
-          };
+          }
+          additionalServiceConfig
+        ];
       };
 
       systemd.timers."btrfs-balance@" = {
@@ -480,60 +513,33 @@ in
 
         unitConfig.RequiresMountsFor = "%f";
 
-        serviceConfig =
-          let
-            btrfsCmd = getExe pkgs.btrfs-progs;
-            btrfsCancelCmd =
-              pkgs.writers.writePython3 "btrfs-scrub-maybe-cancel"
-                {
-                  flakeIgnore = [
-                    # `btrfsCmd` may exceed 80-character line length for some platforms
-                    "E501"
-                  ];
-                }
-                ''
-                  import subprocess
-                  import sys
-
-                  btrfs = "${escape [ "\"" "\\" ] btrfsCmd}"
-                  result = subprocess.run(
-                      [btrfs, "scrub", "cancel"] + sys.argv[1:],
-                      stderr=subprocess.PIPE,
-                      check=False,
-                      shell=False
-                  )
-
-                  # ignore errors if there was no running scrub to cancel
-                  if result.returncode == 2:
-                      sys.exit(0)
-
-                  sys.stderr.buffer.write(result.stderr)
-                  sys.exit(result.returncode)
-                '';
-            additionalScrubArgs = optionals (cfgScrub.limit != null) [
-              "--limit"
-              cfgScrub.limit
-            ];
-          in
+        serviceConfig = mkMerge [
           {
             # simple and not oneshot, otherwise ExecStop is not used
             Type = "simple";
             Nice = 19;
             CPUSchedulingPolicy = "idle";
             IOSchedulingClass = "idle";
-            ExecStart = "${
-              utils.escapeSystemdExecArgs (
-                [
-                  btrfsCmd
-                  "scrub"
-                  "start"
-                  "-B"
-                ]
-                ++ additionalScrubArgs
-              )
-            } %f";
+            ExecStart =
+              let
+                additionalScrubArgs = optionals (cfgScrub.limit != null) [
+                  "--limit"
+                  cfgScrub.limit
+                ];
+              in
+              "${
+                utils.escapeSystemdExecArgs (
+                  [
+                    btrfsStartCmd
+                    "scrub"
+                    "start"
+                    "-B"
+                  ]
+                  ++ additionalScrubArgs
+                )
+              } %f";
             # if the service is stopped before scrub end, cancel it
-            ExecStop = "${utils.escapeSystemdExecArg btrfsCancelCmd} %f";
+            ExecStop = "${utils.escapeSystemdExecArg btrfsCancelCmd} scrub cancel %f";
             # hardening
             # required for starting/cancelling the scrub operation
             CapabilityBoundingSet = [
@@ -564,7 +570,9 @@ in
             SystemCallErrorNumber = "EPERM";
             # no ProtectKernelTunables since /sys/fs/btrfs access is required
             # no User= since written files have to be accessible by scrub commands run manually
-          };
+          }
+          additionalServiceConfig
+        ];
       };
 
       systemd.timers."btrfs-scrub@" = {
diff --git a/nixos/tests/btrfs.nix b/nixos/tests/btrfs.nix
index 43b3827fbdfa..b5f87bd3d803 100644
--- a/nixos/tests/btrfs.nix
+++ b/nixos/tests/btrfs.nix
@@ -140,4 +140,179 @@
         run_scrub("dev-vdb")
     '';
   };
+
+  locking = runTest {
+    name = "btrfs-locking";
+    meta.maintainers = with pkgs.lib.maintainers; [
+      Deric-W
+    ];
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = [
+          pkgs.coreutils
+          pkgs.util-linux
+          pkgs.gnused
+        ];
+        # somehow requires more free disk space that the other tests
+        virtualisation.emptyDiskImages = [ 256 ];
+        virtualisation.fileSystems."/mnt/test" = {
+          fsType = "btrfs";
+          device = "/dev/vdb";
+          autoFormat = true;
+          options = [ "X-mount.mkdir" ];
+        };
+        services.btrfs = {
+          autoScrub.enable = true;
+          autoBalance.enable = true;
+        };
+      };
+
+    testScript = ''
+      import contextlib
+
+      @contextlib.contextmanager
+      def run_service(service):
+        machine.start_job(f"'{service}'")
+        invocation_id = machine.succeed(
+          f"systemctl show --value -p InvocationID '{service}'"
+        ).rstrip()
+
+        yield invocation_id
+
+        machine.wait_until_fails(f"systemctl --quiet is-active '{service}'")
+        machine.fail(f"systemctl is-failed '{service}'")
+        output = machine.succeed(
+          f"journalctl --no-pager _SYSTEMD_INVOCATION_ID={invocation_id}"
+        )
+        t.assertNotRegex(output, "(?i)warning:|error:")
+
+      def wait_for_lock(invocation_id):
+        machine.wait_until_succeeds(
+          f"journalctl --no-pager _SYSTEMD_INVOCATION_ID={invocation_id}"
+          " | grep --quiet 'Acquiring lock on '"
+        )
+
+      start_all()
+      machine.wait_for_unit("multi-user.target")
+
+      fs = "/mnt/test"
+      escaped = "mnt-test"
+      uuid = machine.succeed(
+        f"btrfs filesystem show '{fs}' | sed -n -e '/uuid:/ {{s/^.*uuid: //;p }}'"
+      ).rstrip()
+
+      # disable timers (and possible triggered services) to prevent them
+      # from interfering with the tests
+      for service in ("scrub", "balance"):
+        machine.stop_job(f"'btrfs-{service}@{escaped}.timer'")
+        machine.stop_job(f"'btrfs-{service}@{escaped}.service'")
+
+      # create btrfs runtime directory for manual locking
+      machine.succeed("mkdir -p /run/btrfs")
+
+      for service in ("scrub", "balance"):
+        with subtest(f"Verify that {service} services wait for locks of their filesystem"):
+          lockfile = f"/run/btrfs/maintainance-{uuid}.lock"
+          _, _, pid = machine.succeed(
+            f"flock -x --no-fork '{lockfile}' sleep infinity >&2 & echo $!"
+          ).rstrip().rpartition("\n")
+          with run_service(f"btrfs-{service}@{escaped}.service") as invocation_id:
+            wait_for_lock(invocation_id)
+            machine.succeed(f"kill -SIGTERM {pid}")
+
+      for service in ("scrub", "balance"):
+        with subtest(f"Verify that {service} services ignore locks for other file systems"):
+          lockfile = "/run/btrfs/maintainance-other.lock"
+          _, _, pid = machine.succeed(
+            f"flock -x --no-fork '{lockfile}' sleep infinity >&2 & echo $!"
+          ).rstrip().rpartition("\n")
+          with run_service(f"btrfs-{service}@{escaped}.service"):
+            pass
+          machine.succeed(f"kill -SIGTERM {pid} && rm '{lockfile}'")
+
+      for service in ("scrub", "balance"):
+        with subtest(f"Verify that stopping a {service} service while waiting works"):
+          lockfile = f"/run/btrfs/maintainance-{uuid}.lock"
+          _, _, pid = machine.succeed(
+            f"flock -x --no-fork '{lockfile}' sleep infinity >&2 & echo $!"
+          ).rstrip().rpartition("\n")
+          with run_service(f"btrfs-{service}@{escaped}.service") as invocation_id:
+            wait_for_lock(invocation_id)
+            machine.stop_job(f"btrfs-{service}@{escaped}.service")
+          machine.succeed(f"kill -SIGTERM {pid}")
+    '';
+  };
+
+  no-locking = runTest {
+    name = "btrfs-no-locking";
+    meta.maintainers = with pkgs.lib.maintainers; [
+      Deric-W
+    ];
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = [
+          pkgs.coreutils
+          pkgs.util-linux
+          pkgs.gnused
+        ];
+        # somehow requires more free disk space that the other tests
+        virtualisation.emptyDiskImages = [ 256 ];
+        virtualisation.fileSystems."/mnt/test" = {
+          fsType = "btrfs";
+          device = "/dev/vdb";
+          autoFormat = true;
+          options = [ "X-mount.mkdir" ];
+        };
+        services.btrfs = {
+          allowConcurrency = true;
+          autoScrub.enable = true;
+          autoBalance.enable = true;
+        };
+      };
+
+    testScript = ''
+      def run_service(service):
+        machine.start_job(f"'{service}'")
+        invocation_id = machine.succeed(
+          f"systemctl show --value -p InvocationID '{service}'"
+        ).rstrip()
+        machine.wait_until_fails(f"systemctl --quiet is-active '{service}'")
+        machine.fail(f"systemctl is-failed '{service}'")
+        output = machine.succeed(
+          f"journalctl --no-pager _SYSTEMD_INVOCATION_ID={invocation_id}"
+        )
+        t.assertNotRegex(output, "(?i)warning:|error:")
+
+      start_all()
+      machine.wait_for_unit("multi-user.target")
+
+      fs = "/mnt/test"
+      escaped = "mnt-test"
+      uuid = machine.succeed(
+        f"btrfs filesystem show '{fs}' | sed -n -e '/uuid:/ {{s/^.*uuid: //;p }}'"
+      ).rstrip()
+
+      # disable timers (and possible triggered services) to prevent them
+      # from interfering with the tests
+      for service in ("scrub", "balance"):
+        machine.stop_job(f"'btrfs-{service}@{escaped}.timer'")
+        machine.stop_job(f"'btrfs-{service}@{escaped}.service'")
+
+      # create btrfs runtime directory for manual locking
+      machine.succeed("mkdir -p /run/btrfs")
+
+      for service in ("scrub", "balance"):
+        with subtest(f"Verify that {service} services do not wait for locks"):
+          lockfile = f"/run/btrfs/maintainance-{uuid}.lock"
+          _, _, pid = machine.succeed(
+            f"flock -x --no-fork '{lockfile}' sleep infinity >&2 & echo $!"
+          ).rstrip().rpartition("\n")
+          run_service(f"btrfs-{service}@{escaped}.service")
+          machine.succeed(f"kill -SIGTERM {pid}")
+    '';
+  };
 }
