From: "Raul E Rangel" <raul@bestmail.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/zfs: support clearing cached passphrases from the keyring after initrd
Date: Tue, 22 Dec 2026 23:34:48 +0000
Message-ID: <606205.patch.94fb459c7fc5@nixpkgs.nixlore.dev>
In-Reply-To: <606205@nixpkgs.nixlore.dev>
References: <606205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606205/commits/94fb459c7fc59e2f3a1abac7ebec8ba85b7deca4
X-GitHub-Login: ismell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When boot.zfs.useKeyringForCredentials is enabled, systemd-ask-password
leaves entered passphrases (including mistyped attempts) in the root
user's kernel keyring (@u) for 2.5 minutes, which survives switch-root
into stage 2. When every encrypted pool unlocks during stage 1, stage 2
does not need those cached passphrases.

Add boot.zfs.clearKeyringAfterInitrd (default false). When both this
option and boot.zfs.useKeyringForCredentials are enabled (and at least
one pool imports in initrd):

- Add a stage-1 oneshot unit zfs-clear-keyring.service with
  KeyringMode = "shared", ordered after zfs-import.target and all
  stage-1 zfs-import-<pool>.service units (plus cryptsetup.target when
  boot.zfs.keyringKeyName == "cryptsetup"), and before zfs.target so
  that it finishes before switch-root.
- Add keyctl from pkgs.keyutils to boot.initrd.systemd.storePaths.
- Revoke and unlink either the shared boot.zfs.keyringKeyName entry or
  each per-dataset zfs-<dataset> entry under initrdPools from @u. Unroll
  per-pool commands in Nix so that single-pool configurations pass
  systemd.enableStrictShellChecks without SC2043. Loaded ZFS encryption
  keys remain intact inside the ZFS kernel module, so existing datasets
  stay mounted and new child datasets can still be created.

Extend nixosTests.zfs.keyring-credentials:

- Confirm that @u still holds the cached key in stage 2 when
  clearKeyringAfterInitrd is false (subtest 1).
- Enable clearKeyringAfterInitrd in per-dataset mode (subtest 3) and
  confirm that zfs-pool1, zfs-pool2, and zfs-pool2/same are absent from
  @u in stage 2.
- Add subtest 4 to confirm that clearKeyringAfterInitrd removes the
  shared zfs key before stage 2 while both pools remain unlocked and
  creating a new child dataset (pool2/after-clear) succeeds.

Also add a NixOS 27.05 release-notes entry covering the three new
boot.zfs options added by this series.

Assisted-by: Antigravity (Neon)
---
 .../manual/release-notes/rl-2705.section.md   |  5 +
 nixos/modules/tasks/filesystems/zfs.nix       | 96 ++++++++++++++++---
 nixos/tests/zfs.nix                           | 45 ++++++++-
 3 files changed, 133 insertions(+), 13 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 03a4254d5017..f66bf43ede02 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -111,6 +111,11 @@
 
 - The `services.tayga` module was reworked to use an RFC 42 style [](#opt-services.tayga.settings) option that maps directly to {manpage}`tayga.conf(5)`. Several options moved into it, e.g. `services.tayga.ipv4.address` is now `services.tayga.settings.ipv4-addr`. The old option names still work but emit a warning.
 
+- Encrypted ZFS pools gained three new initrd and keyring options:
+  - {option}`boot.zfs.pools.<name>.importInInitrd` imports and unlocks non-root pools during stage 1 (initrd) alongside the root pool, so that you can unlock them over initrd SSH without adding a dummy `neededForBoot = true` mountpoint.
+  - {option}`boot.zfs.keyringKeyName` sets a shared kernel keyring key name for `systemd-ask-password` across prompted encrypted ZFS datasets, allowing multiple pools or datasets with the same passphrase to unlock after one prompt (including across stage 1 and stage 2).
+  - {option}`boot.zfs.clearKeyringAfterInitrd` revokes and unlinks cached ZFS passphrases from root's kernel keyring (`@u`) after stage-1 pool imports finish and before switching to stage 2.
+
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
 - `services.openssh` now generates an ECDSA NIST P-384 host key at {file}`/etc/ssh/ssh_host_ecdsa_nistp384_key` by default.
diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 6e1036244ab2..7a29526fee7a 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -521,6 +521,28 @@ in
         '';
       };
 
+      clearKeyringAfterInitrd = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        example = true;
+        description = ''
+          Whether to revoke and unlink ZFS passphrases cached by
+          `systemd-ask-password` from the root user's Linux kernel keyring (`@u`)
+          after stage-1 ZFS pool imports finish and before switching to stage 2.
+
+          Enabling this option closes the 2.5-minute window during which host root
+          processes in stage 2 could read the plaintext passphrase from `@u`, while
+          keeping loaded ZFS encryption keys intact inside the ZFS kernel module.
+          It has no effect unless {option}`boot.zfs.useKeyringForCredentials` is
+          enabled.
+
+          Do not enable this option if stage-2 services need passphrases cached
+          during stage 1 (for example, stage-2 pools in {option}`boot.zfs.extraPools`,
+          or stage-2 LUKS volumes when {option}`boot.zfs.keyringKeyName` is set to
+          `"cryptsetup"`).
+        '';
+      };
+
       passwordTimeout = lib.mkOption {
         type = lib.types.int;
         default = 0;
@@ -890,17 +912,64 @@ in
 
         systemd = {
           packages = [ cfgZfs.package ];
-          services = lib.listToAttrs (
-            map (
-              pool:
-              lib.nameValuePair "zfs-import-${pool}" (createImportService {
-                inherit pool;
-                systemd = config.boot.initrd.systemd.package;
-                force = if lib.elem pool rootPools then cfgZfs.forceImportRoot else cfgZfs.forceImportAll;
-                prefix = "/sysroot";
-              })
-            ) initrdPools
-          );
+          services =
+            lib.listToAttrs (
+              map (
+                pool:
+                lib.nameValuePair "zfs-import-${pool}" (createImportService {
+                  inherit pool;
+                  systemd = config.boot.initrd.systemd.package;
+                  force = if lib.elem pool rootPools then cfgZfs.forceImportRoot else cfgZfs.forceImportAll;
+                  prefix = "/sysroot";
+                })
+              ) initrdPools
+            )
+            //
+              lib.optionalAttrs
+                (cfgZfs.useKeyringForCredentials && cfgZfs.clearKeyringAfterInitrd && initrdPools != [ ])
+                {
+                  zfs-clear-keyring = {
+                    description = "Clear cached ZFS passphrases from kernel keyring";
+                    after = [
+                      "zfs-import.target"
+                    ]
+                    ++ map (pool: "zfs-import-${pool}.service") initrdPools
+                    ++ lib.optional (cfgZfs.keyringKeyName == "cryptsetup") "cryptsetup.target";
+                    before = [
+                      "zfs.target"
+                      "shutdown.target"
+                    ];
+                    wantedBy = [ "zfs.target" ];
+                    conflicts = [ "shutdown.target" ];
+                    unitConfig = {
+                      DefaultDependencies = "no";
+                    };
+                    serviceConfig = {
+                      Type = "oneshot";
+                      RemainAfterExit = true;
+                      KeyringMode = "shared";
+                    };
+                    script = ''
+                      clear_key() {
+                        local keyname="$1" id
+                        if id=$(${pkgs.keyutils}/bin/keyctl search @u user "$keyname" 2>/dev/null); then
+                          ${pkgs.keyutils}/bin/keyctl revoke "$id" || true
+                          ${pkgs.keyutils}/bin/keyctl unlink "$id" @u || true
+                        fi
+                      }
+                      ${
+                        if cfgZfs.keyringKeyName != null then
+                          "clear_key ${lib.escapeShellArg cfgZfs.keyringKeyName}"
+                        else
+                          lib.concatMapStringsSep "\n" (pool: ''
+                            ${cfgZfs.package}/sbin/zfs list -rHo name -t volume,filesystem ${lib.escapeShellArg pool} 2>/dev/null | while IFS= read -r ds; do
+                              clear_key "zfs-$ds"
+                            done || true
+                          '') initrdPools
+                      }
+                    '';
+                  };
+                };
           targets.zfs-import = {
             wantedBy = [ "zfs.target" ];
             before = [ "zfs.target" ];
@@ -919,7 +988,10 @@ in
             "${cfgZfs.package}/lib/udev/vdev_id"
             "${cfgZfs.package}/lib/udev/zvol_id"
           ]
-          ++ lib.optional cfgZfs.useKeyringForCredentials "${config.boot.initrd.systemd.package.util-linux}/bin/flock";
+          ++ lib.optional cfgZfs.useKeyringForCredentials "${config.boot.initrd.systemd.package.util-linux}/bin/flock"
+          ++ lib.optional (
+            cfgZfs.useKeyringForCredentials && cfgZfs.clearKeyringAfterInitrd && initrdPools != [ ]
+          ) "${pkgs.keyutils}/bin/keyctl";
         };
         services.udev.packages = [ cfgZfs.package ]; # to hook zvol naming, in stage 1
       };
diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
index f8c496668840..3289cbc5187a 100644
--- a/nixos/tests/zfs.nix
+++ b/nixos/tests/zfs.nix
@@ -535,7 +535,10 @@ in
         boot.supportedFilesystems.zfs = lib.mkIf (!config.isSpecialisation) true;
         boot.zfs.devNodes = "/dev/disk/by-uuid";
         boot.zfs.forceImportRoot = false;
-        environment.systemPackages = [ pkgs.parted ];
+        environment.systemPackages = [
+          pkgs.parted
+          pkgs.keyutils
+        ];
 
         specialisation.stage1Shared.configuration = {
           boot.zfs.keyringKeyName = "zfs";
@@ -556,6 +559,14 @@ in
 
         specialisation.stage1PerDataset.configuration = {
           boot.zfs.useKeyringForCredentials = true;
+          boot.zfs.clearKeyringAfterInitrd = true;
+          boot.zfs.pools.pool1.importInInitrd = true;
+          boot.zfs.pools.pool2.importInInitrd = true;
+        };
+
+        specialisation.stage1ClearShared.configuration = {
+          boot.zfs.keyringKeyName = "zfs";
+          boot.zfs.clearKeyringAfterInitrd = true;
           boot.zfs.pools.pool1.importInInitrd = true;
           boot.zfs.pools.pool2.importInInitrd = true;
         };
@@ -568,6 +579,8 @@ in
         stage1ToStage2 = nodes.machine.specialisation.stage1ToStage2.configuration.system.build.toplevel;
         stage1PerDataset =
           nodes.machine.specialisation.stage1PerDataset.configuration.system.build.toplevel;
+        stage1ClearShared =
+          nodes.machine.specialisation.stage1ClearShared.configuration.system.build.toplevel;
       in
       # python
       ''
@@ -626,6 +639,7 @@ in
                 "mkdir -p /mnt/pool1-noauto",
                 "mount /mnt/pool1-noauto",
                 "mountpoint -q /mnt/pool1-noauto",
+                "systemd-run --wait -p KeyringMode=shared keyctl search @u user zfs",
             )
             machine.fail("journalctl -b | grep -i 'ordering cycle'")
 
@@ -668,6 +682,9 @@ in
                 machine.send_console("sharedpass\n")
             machine.wait_for_unit("multi-user.target")
             assert machine.get_console_log().count("Starting password query on /dev/${serialDevice}.") == 3
+            machine.fail("systemd-run --wait -p KeyringMode=shared keyctl search @u user zfs-pool1")
+            machine.fail("systemd-run --wait -p KeyringMode=shared keyctl search @u user zfs-pool2")
+            machine.fail("systemd-run --wait -p KeyringMode=shared keyctl search @u user zfs-pool2/same")
             machine.succeed(
                 "zfs get -Ho value keystatus pool1 | grep -Fx available",
                 "zfs get -Ho value keystatus pool2 | grep -Fx available",
@@ -677,6 +694,32 @@ in
                 "mountpoint -q /pool2/same",
             )
             machine.fail("journalctl -b | grep -i 'ordering cycle'")
+
+        with subtest("clearKeyringAfterInitrd revokes shared cached passphrase before stage 2"):
+            machine.succeed(
+                "zfs destroy pool2/same",
+                "${stage1ClearShared}/bin/switch-to-configuration boot",
+                "sync",
+                "zpool export pool1",
+                "zpool export pool2",
+            )
+            machine.crash()
+            machine.start()
+            # Enter the passphrase once; both stage-1 pools unlock before clearing @u.
+            machine.wait_for_console_text("Starting password query on /dev/${serialDevice}.")
+            machine.send_console("sharedpass\n")
+            machine.wait_for_unit("multi-user.target")
+            assert machine.get_console_log().count("Starting password query on /dev/${serialDevice}.") == 1
+            machine.fail("systemd-run --wait -p KeyringMode=shared keyctl search @u user zfs")
+            machine.succeed(
+                "zfs get -Ho value keystatus pool1 | grep -Fx available",
+                "zfs get -Ho value keystatus pool2 | grep -Fx available",
+                "mountpoint -q /pool1",
+                "mountpoint -q /pool2",
+                "zfs create pool2/after-clear",
+                "mountpoint -q /pool2/after-clear",
+            )
+            machine.fail("journalctl -b | grep -i 'ordering cycle'")
       '';
   };
 }
