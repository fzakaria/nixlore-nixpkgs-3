From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/btrfs: add autoBalance option
Date: Sun, 11 Oct 2026 00:17:28 +0000
Message-ID: <572642.patch.407e7671f665@nixpkgs.nixlore.dev>
In-Reply-To: <572642@nixpkgs.nixlore.dev>
References: <572642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572642/commits/407e7671f665f9dfe951e8e07c1b096199927d2a
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/tasks/filesystems/btrfs.nix     | 332 ++++++++++++++++--
 2 files changed, 312 insertions(+), 22 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 007b6522bfe4..86611d2fb8dc 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -51,6 +51,8 @@
 
 - The `services.tayga` module was reworked to use an RFC 42 style [](#opt-services.tayga.settings) option that maps directly to {manpage}`tayga.conf(5)`. Several options moved into it, e.g. `services.tayga.ipv4.address` is now `services.tayga.settings.ipv4-addr`. The old option names still work but emit a warning.
 
+- `services.btrfs.autoBalance` has been added to periodically balance btrfs filesystems, reclaiming space from partially empty block groups and preventing metadata space from filling up.
+
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
index 968ad0dbfeff..b83f6f12af5d 100644
--- a/nixos/modules/tasks/filesystems/btrfs.nix
+++ b/nixos/modules/tasks/filesystems/btrfs.nix
@@ -8,8 +8,10 @@
 
 let
   inherit (lib)
+    all
     mkEnableOption
     mkOption
+    literalExpression
     types
     mkMerge
     mkIf
@@ -20,23 +22,174 @@ let
     foldl'
     getExe
     escape
+    versionAtLeast
     versionOlder
+    isInt
+    filter
+    concatLists
     ;
 
   inInitrd = config.boot.initrd.supportedFilesystems.btrfs or false;
   inSystem = config.boot.supportedFilesystems.btrfs or false;
 
+  cfgBalance = config.services.btrfs.autoBalance;
   cfgScrub = config.services.btrfs.autoScrub;
 
+  enableAutoBalance = cfgBalance.enable;
   enableAutoScrub = cfgScrub.enable;
-  enableBtrfs = inInitrd || inSystem || enableAutoScrub;
+  enableBtrfs = inInitrd || inSystem || enableAutoScrub || enableAutoBalance;
 
+  usageType =
+    let
+      inherit (types)
+        either
+        nullOr
+        ints
+        strMatching
+        ;
+      percentageType = ints.between 0 100;
+      percentRegex = "([0-9]?[0-9]|100)";
+      fullRange = "${percentRegex}\\.\\.${percentRegex}";
+      implicitMinimum = "\\.\\.${percentRegex}";
+      implicitMaximum = "${percentRegex}\\.\\.";
+      rangeType = strMatching "${fullRange}|${implicitMinimum}|${implicitMaximum}";
+    in
+    nullOr (either percentageType rangeType);
+
+  limitType =
+    let
+      inherit (types)
+        either
+        nullOr
+        ints
+        strMatching
+        ;
+      chunksRegex = "([0-9]+)";
+      fullRange = "${chunksRegex}\\.\\.${chunksRegex}";
+      implicitMinimum = "\\.\\.${chunksRegex}";
+      implicitMaximum = "${chunksRegex}\\.\\.";
+      rangeType = strMatching "${fullRange}|${implicitMinimum}|${implicitMaximum}";
+    in
+    nullOr (either ints.unsigned rangeType);
+
+  # This will remove duplicated units from either having a filesystem mounted multiple
+  # time, or additionally mounted subvolumes, as well as having a filesystem span
+  # multiple devices (provided the same device is used to mount said filesystem).
+  defaultFilesystems =
+    let
+      isDeviceInList = list: device: filter (e: e.device == device) list != [ ];
+
+      uniqueDeviceList = foldl' (acc: e: if isDeviceInList acc e.device then acc else acc ++ [ e ]) [ ];
+    in
+    map (e: e.mountPoint) (
+      uniqueDeviceList (
+        mapAttrsToList (name: fs: {
+          mountPoint = fs.mountPoint;
+          device = fs.device;
+        }) (filterAttrs (name: fs: fs.fsType == "btrfs") config.fileSystems)
+      )
+    );
 in
 
 {
   options = {
-    # One could also do regular btrfs balances, but that shouldn't be necessary
-    # during normal usage and as long as the filesystems aren't filled near capacity
+    services.btrfs.autoBalance = {
+      enable = mkEnableOption "regular btrfs balance";
+
+      fileSystems = mkOption {
+        type = types.listOf types.path;
+        example = [ "/" ];
+        description = ''
+          List of paths to btrfs filesystems to regularly call {command}`btrfs balance` on.
+          Defaults to all mount points with btrfs filesystems.
+          Note that if you have filesystems that span multiple devices (e.g. RAID), you should
+          take care to use the same device for any given mount point and let btrfs take care
+          of automatically mounting the rest, in order to avoid balancing the same data multiple
+          times.
+        '';
+      };
+
+      interval = mkOption {
+        default = "weekly";
+        type = types.str;
+        example = "monthly";
+        description = ''
+          Systemd calendar expression for when to balance btrfs filesystems.
+          The default period is once a week.
+          See
+          {manpage}`systemd.time(7)`
+          for more information on the syntax.
+        '';
+      };
+
+      dusage = mkOption {
+        default = if versionAtLeast config.boot.kernelPackages.kernel.version "3.3" then 10 else null;
+        defaultText = literalExpression ''
+          if lib.versionAtLeast config.boot.kernelPackages.kernel.version "3.3" then 10 else null
+        '';
+        type = usageType;
+        example = "..10";
+        description = ''
+          Relocate data block groups with matching usage.
+          Single numbers N are equivalent to "at most N percent used" (range `..N`),
+          with custom ranges being supported.
+
+          Lower values (or smaller ranges) mean cheaper, faster balances that only touch
+          near-empty chunks; higher values (or larger ranges) reclaim more space but take
+          longer.
+        '';
+      };
+
+      musage = mkOption {
+        default = null;
+        type = usageType;
+        example = "..5";
+        description = ''
+          Relocate metadata block groups with matching usage.
+          Single numbers N are equivalent to "at most N percent used" (range `..N`),
+          with custom ranges being supported.
+
+          Lower values (or smaller ranges) mean cheaper, faster balances that only touch
+          near-empty chunks; higher values (or larger ranges) reclaim more space but take
+          longer.
+
+          CAUTION: Balancing metadata block groups increases the risk of the filesystem
+          becoming read-only if new metadata block groups need to be allocated and no
+          free space is available.
+        '';
+      };
+
+      dlimit = mkOption {
+        default = null;
+        type = limitType;
+        example = "..10";
+        description = ''
+          Relocate data block groups, limiting the number of processed block groups.
+          Single numbers N are equivalent to "at most N chunks" (range `..N`),
+          with custom ranges being supported.
+
+          This can be used to limit the amount of work done by a single balance run.
+        '';
+      };
+
+      mlimit = mkOption {
+        default = null;
+        type = limitType;
+        example = "..10";
+        description = ''
+          Relocate metadata block groups, limiting the number of processed block groups.
+          Single numbers N are equivalent to "at most N chunks" (range `..N`),
+          with custom ranges being supported.
+
+          This can be used to limit the amount of work done by a single balance run.
+
+          CAUTION: Balancing metadata block groups increases the risk of the filesystem
+          becoming read-only if new metadata block groups need to be allocated and no
+          free space is available.
+        '';
+      };
+    };
+
     services.btrfs.autoScrub = {
       enable = mkEnableOption "regular btrfs scrub";
 
@@ -104,6 +257,159 @@ in
       boot.initrd.systemd.initrdBin = [ pkgs.btrfs-progs ];
     })
 
+    (mkIf enableAutoBalance {
+      assertions =
+        let
+          mkFilterAssertion = option: {
+            assertion =
+              versionOlder config.boot.kernelPackages.kernel.version "3.3" -> cfgBalance.${option} == null;
+            message = ''
+              Enabling 'services.btrfs.autoBalance.${option}` requires at least a linux 3.3 kernel.
+            '';
+          };
+          mkRangeAssertion = option: {
+            assertion =
+              versionOlder config.boot.kernelPackages.kernel.version "4.4"
+              -> (isInt cfgBalance.${option} || cfgBalance.${option} == null);
+            message = ''
+              Kernels prior to 4.4 do not accept ranges for the option 'services.btrfs.autoBalance.${option}'.
+            '';
+          };
+          filterOptions = [
+            "dusage"
+            "musage"
+            "dlimit"
+            "mlimit"
+          ];
+        in
+        [
+          {
+            assertion = cfgBalance.enable -> (cfgBalance.fileSystems != [ ]);
+            message = ''
+              If 'services.btrfs.autoBalance' is enabled, you need to have at least one
+              btrfs file system mounted via 'fileSystems' or specify a list manually
+              in 'services.btrfs.autoBalance.fileSystems'.
+            '';
+          }
+        ]
+        ++ map mkFilterAssertion filterOptions
+        ++ map mkRangeAssertion filterOptions;
+
+      warnings =
+        optionals
+          (all (option: cfgBalance.${option} == null) [
+            "dusage"
+            "musage"
+            "dlimit"
+            "mlimit"
+          ])
+          [
+            ''
+              Balancing btrfs filesystems without any filters (possible by explicitly setting all
+              filter options of `services.btrfs.autoBalance` to `null`) will result in basically
+              all data in the filesystem being moved, which, depending of the filesystem size,
+              can take very long.
+            ''
+          ];
+
+      services.btrfs.autoBalance.fileSystems = mkDefault defaultFilesystems;
+
+      systemd.services."btrfs-balance@" = {
+        description = "btrfs balance on %f";
+        documentation = [ "man:btrfs-balance(8)" ];
+        # balance prevents suspend2ram or proper shutdown
+        conflicts = [
+          "shutdown.target"
+          "sleep.target"
+        ];
+        before = [
+          "shutdown.target"
+          "sleep.target"
+        ];
+
+        unitConfig.RequiresMountsFor = "%f";
+
+        serviceConfig =
+          let
+            btrfsCmd = getExe pkgs.btrfs-progs;
+            btrfsCancelCmd =
+              pkgs.writers.writePython3 "btrfs-balance-maybe-cancel"
+                {
+                  flakeIgnore = [
+                    # `btrfsCmd` may exceed 80-character line length for some platforms
+                    "E501"
+                  ];
+                }
+                ''
+                  import subprocess
+                  import sys
+
+                  btrfs = "${escape [ "\"" "\\" ] btrfsCmd}"
+                  result = subprocess.run(
+                      [btrfs, "balance", "cancel"] + sys.argv[1:],
+                      stderr=subprocess.PIPE,
+                      check=False,
+                      shell=False
+                  )
+
+                  # ignore errors if there was no running balance to cancel
+                  if result.returncode == 2:
+                      sys.exit(0)
+
+                  sys.stderr.buffer.write(result.stderr)
+                  sys.exit(result.returncode)
+                '';
+            additionalBalanceArgs =
+              let
+                mkArg =
+                  option: optionals (cfgBalance.${option} != null) [ "-${option}=${toString cfgBalance.${option}}" ];
+              in
+              concatLists (
+                map mkArg [
+                  "dusage"
+                  "musage"
+                  "dlimit"
+                  "mlimit"
+                ]
+              );
+          in
+          {
+            # simple and not oneshot, otherwise ExecStop is not used
+            Type = "simple";
+            Nice = 19;
+            CPUSchedulingPolicy = "idle";
+            IOSchedulingClass = "idle";
+            ExecStart = "${
+              utils.escapeSystemdExecArgs (
+                [
+                  btrfsCmd
+                  "balance"
+                  "start"
+                ]
+                ++ additionalBalanceArgs
+              )
+            } %f";
+            # if the service is stopped before balance end, cancel it
+            ExecStop = "${utils.escapeSystemdExecArg btrfsCancelCmd} %f";
+          };
+      };
+
+      systemd.timers."btrfs-balance@" = {
+        description = "Regular btrfs balance on %f";
+        documentation = [ "man:btrfs-balance(8)" ];
+
+        timerConfig = {
+          OnCalendar = cfgBalance.interval;
+          AccuracySec = "1d";
+          Persistent = true;
+        };
+      };
+
+      systemd.targets.timers.wants = map (
+        fs: "btrfs-balance@${utils.escapeSystemdPath fs}.timer"
+      ) cfgBalance.fileSystems;
+    })
+
     (mkIf enableAutoScrub {
       assertions = [
         {
@@ -116,25 +422,7 @@ in
         }
       ];
 
-      # This will remove duplicated units from either having a filesystem mounted multiple
-      # time, or additionally mounted subvolumes, as well as having a filesystem span
-      # multiple devices (provided the same device is used to mount said filesystem).
-      services.btrfs.autoScrub.fileSystems =
-        let
-          isDeviceInList = list: device: builtins.filter (e: e.device == device) list != [ ];
-
-          uniqueDeviceList = foldl' (acc: e: if isDeviceInList acc e.device then acc else acc ++ [ e ]) [ ];
-        in
-        mkDefault (
-          map (e: e.mountPoint) (
-            uniqueDeviceList (
-              mapAttrsToList (name: fs: {
-                mountPoint = fs.mountPoint;
-                device = fs.device;
-              }) (filterAttrs (name: fs: fs.fsType == "btrfs") config.fileSystems)
-            )
-          )
-        );
+      services.btrfs.autoScrub.fileSystems = mkDefault defaultFilesystems;
 
       systemd.services."btrfs-scrub@" = {
         description = "btrfs scrub on %f";
