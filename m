From: "Raul E Rangel" <raul@bestmail.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/zfs: support sharing cached passphrases via the kernel keyring
Date: Tue, 22 Dec 2026 23:34:47 +0000
Message-ID: <606205.patch.6947c1cf8f71@nixpkgs.nixlore.dev>
In-Reply-To: <606205@nixpkgs.nixlore.dev>
References: <606205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606205/commits/6947c1cf8f71f45d35baa34ac733a57573c3c10b
X-GitHub-Login: ismell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, enabling boot.zfs.useKeyringForCredentials only passed
--keyname=zfs-$ds to systemd-ask-password. Three gaps prevented separate
pools or datasets from reusing one typed passphrase:

- Each import unit used systemd's default KeyringMode = "private", which
  prevented separate services from sharing the root user's kernel keyring.
- The key name included the dataset name, so each dataset stored and looked
  up a separate entry.
- The import script never passed --accept-cached, so systemd-ask-password
  never returned a passphrase that was already cached.

Fix these gaps while keeping boot.zfs.useKeyringForCredentials = true
working with per-dataset keys:

- Set KeyringMode = "shared" on zfs-import-<pool> units when
  boot.zfs.useKeyringForCredentials is enabled. Restore example = true on
  that option and document that systemd-ask-password keeps entered
  passphrases (including mistyped entries) in root's kernel user keyring
  (@u) for 2.5 minutes into stage 2.
- Add boot.zfs.keyringKeyName so that users can pick a shared key name
  for prompted encrypted ZFS datasets (for example, "zfs", or "cryptsetup"
  to share a passphrase with systemd-cryptsetup, noting the parallel
  stage-1 race unless ordered after cryptsetup.target). Reject empty or
  whitespace-only strings, CR/LF newlines, and strings of 4096 bytes or
  more, with a matching type description. Setting this option enables
  boot.zfs.useKeyringForCredentials by default. Leaving it null keeps the
  existing per-dataset key name (zfs-<dataset>).
- Add flock from systemd's util-linux package to
  boot.initrd.systemd.storePaths and use /run/zfs-load-key.lock to
  serialize the cache check, interactive prompt retries, and zfs load-key
  calls. Create the lock file with mode 0600 inside a subshell (restoring
  umask afterward) and close fd 9 before invoking child commands, so that
  unprivileged local users cannot block stage-2 pool imports by holding a
  read-only flock. Disk discovery and zpool import still run in parallel,
  while a second import unit waits for the first unit to store a
  passphrase in the keyring before prompting.
- Change the initial attempt in the import script to call
  systemd-ask-password with --accept-cached --multiple and try every cached
  passphrase against zfs load-key. If the user submits an empty line when
  the keyring is empty, pass a newline to zfs load-key so that ZFS still
  prints an error. Save the last error message and print it to stderr only
  if none of the cached passphrases match. That way, a mistyped passphrase
  still prints the error from ZFS, while failed attempts with earlier
  cached passphrases produce no error output when a later cached passphrase
  succeeds. If none match, fall back to interactive prompts without
  --accept-cached (still storing the new entry under the same key name).

Add the VM test nixosTests.zfs.keyring-credentials with three subtests:
two stage-1 pools sharing a passphrase (with empty-Enter, a mistyped
attempt, exact error counts, a child dataset using a different passphrase,
a noauto-only legacy mount, and mode 0600 on /run/zfs-load-key.lock);
a stage-1 passphrase unlocking a stage-2 pool listed in
boot.zfs.extraPools; and per-dataset keyring mode with a child dataset
name containing "/". Specialisations omit boot.supportedFilesystems.zfs
so that the test also covers auto-enabling ZFS for importInInitrd pools.

Assisted-by: Antigravity (Neon)
---
 nixos/modules/tasks/filesystems/zfs.nix | 124 +++++++++++++++--
 nixos/tests/zfs.nix                     | 174 ++++++++++++++++++++++++
 2 files changed, 288 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index f8c67d7026fe..6e1036244ab2 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -189,6 +189,9 @@ let
       serviceConfig = {
         Type = "oneshot";
         RemainAfterExit = true;
+      }
+      // lib.optionalAttrs cfgZfs.useKeyringForCredentials {
+        KeyringMode = "shared";
       };
       environment.ZFS_FORCE = lib.optionalString force "-f";
       script =
@@ -229,14 +232,69 @@ let
                   none )
                     ;;
                   prompt )
-                    tries=3
-                    success=false
-                    while [[ $success != true ]] && [[ $tries -gt 0 ]]; do
-                      ${systemd}/bin/systemd-ask-password ${lib.optionalString cfgZfs.useKeyringForCredentials "--keyname=zfs-$ds"} --timeout=${toString cfgZfs.passwordTimeout} "Enter key for $ds:" | ${cfgZfs.package}/sbin/zfs load-key "$ds" \
-                        && success=true \
-                        || tries=$((tries - 1))
-                    done
-                    [[ $success = true ]]
+                    ${
+                      if cfgZfs.useKeyringForCredentials then
+                        let
+                          keyNameExpr =
+                            if cfgZfs.keyringKeyName != null then lib.escapeShellArg cfgZfs.keyringKeyName else ''"zfs-$ds"'';
+                        in
+                        ''
+                          (
+                            old_umask=$(umask)
+                            umask 077
+                            exec 9>>/run/zfs-load-key.lock
+                            umask "$old_umask"
+                            ${systemd.util-linux}/bin/flock 9
+                            # Keep 3 interactive retries after the initial --accept-cached pass so a
+                            # non-matching cached passphrase does not consume a retry. When the keyring
+                            # is empty, a first mistyped entry yields 4 total prompts because
+                            # systemd-ask-password does not distinguish a cache hit from an interactive
+                            # prompt; printing last_err preserves ZFS feedback in that case.
+                            tries=3
+                            success=false
+                            keyname=${keyNameExpr}
+                            if pws=$(${systemd}/bin/systemd-ask-password --keyname="$keyname" --accept-cached --multiple --timeout=${toString cfgZfs.passwordTimeout} "Enter key for $ds:" 9>&-); then
+                              last_err=""
+                              tried=false
+                              while IFS= read -r pw; do
+                                [[ -n "$pw" ]] || continue
+                                tried=true
+                                if last_err=$(printf '%s\n' "$pw" | ${cfgZfs.package}/sbin/zfs load-key "$ds" 9>&- 2>&1); then
+                                  success=true
+                                  break
+                                fi
+                              done <<< "$pws"
+                              if [[ $tried != true ]]; then
+                                last_err=$(printf '\n' | ${cfgZfs.package}/sbin/zfs load-key "$ds" 9>&- 2>&1) || true
+                              fi
+                              if [[ $success != true ]] && [[ -n "$last_err" ]]; then
+                                printf '%s\n' "$last_err" >&2
+                              fi
+                            else
+                              tries=$((tries - 1))
+                            fi
+                            while [[ $success != true ]] && [[ $tries -gt 0 ]]; do
+                              if ${systemd}/bin/systemd-ask-password --keyname="$keyname" --timeout=${toString cfgZfs.passwordTimeout} "Enter key for $ds:" 9>&- | ${cfgZfs.package}/sbin/zfs load-key "$ds" 9>&-; then
+                                success=true
+                              else
+                                tries=$((tries - 1))
+                              fi
+                            done
+                            [[ $success = true ]]
+                          )
+                        ''
+                      else
+                        ''
+                          tries=3
+                          success=false
+                          while [[ $success != true ]] && [[ $tries -gt 0 ]]; do
+                            ${systemd}/bin/systemd-ask-password --timeout=${toString cfgZfs.passwordTimeout} "Enter key for $ds:" | ${cfgZfs.package}/sbin/zfs load-key "$ds" \
+                              && success=true \
+                              || tries=$((tries - 1))
+                          done
+                          [[ $success = true ]]
+                        ''
+                    }
                     ;;
                   * )
                     ${cfgZfs.package}/sbin/zfs load-key "$ds"
@@ -416,7 +474,52 @@ in
         '';
       };
 
-      useKeyringForCredentials = lib.mkEnableOption "Uses the kernel keyring for encryption credentials with keyname=zfs-<poolname>";
+      useKeyringForCredentials = lib.mkOption {
+        type = lib.types.bool;
+        default = cfgZfs.keyringKeyName != null;
+        defaultText = lib.literalExpression "config.boot.zfs.keyringKeyName != null";
+        example = true;
+        description = ''
+          Whether to cache and reuse ZFS encryption passphrases in the root
+          user's Linux kernel keyring through `systemd-ask-password`.
+
+          `systemd-ask-password` keeps entered passphrases (including mistyped
+          attempts) in the root user's kernel keyring (`@u`) for 2.5 minutes, so
+          they remain readable by host root processes in stage 2 until expiry.
+
+          When enabled without {option}`boot.zfs.keyringKeyName`, each dataset
+          uses the per-dataset key name `zfs-<dataset>`. Set
+          {option}`boot.zfs.keyringKeyName` to share a single passphrase across
+          multiple pools or datasets, or with `systemd-cryptsetup`.
+        '';
+      };
+
+      keyringKeyName = lib.mkOption {
+        type = lib.types.nullOr (
+          lib.types.addCheck lib.types.nonEmptyStr (
+            s: builtins.match "[^\n\r]+" s != null && builtins.stringLength s < 4096
+          )
+          // {
+            description = "non-empty single-line string shorter than 4096 bytes";
+          }
+        );
+        default = null;
+        example = "zfs";
+        description = ''
+          Shared key name in the kernel keyring to pass to
+          `systemd-ask-password --keyname` for prompted encrypted ZFS datasets.
+
+          Setting this option enables {option}`boot.zfs.useKeyringForCredentials`
+          by default, so that multiple pools or datasets with the same passphrase
+          can unlock after a single prompt (including across stage 1 and stage 2).
+          Set this to `"cryptsetup"` to share a passphrase with LUKS volumes that
+          `systemd-cryptsetup` unlocks. When unlocking both LUKS volumes and ZFS
+          pools during stage 1, `systemd-cryptsetup` and `zfs-import-<pool>` run
+          in parallel and can both prompt before either caches the passphrase
+          unless you order `zfs-import-<pool>` after `cryptsetup.target` (or
+          import the ZFS pool in stage 2).
+        '';
+      };
 
       passwordTimeout = lib.mkOption {
         type = lib.types.int;
@@ -815,7 +918,8 @@ in
           storePaths = [
             "${cfgZfs.package}/lib/udev/vdev_id"
             "${cfgZfs.package}/lib/udev/zvol_id"
-          ];
+          ]
+          ++ lib.optional cfgZfs.useKeyringForCredentials "${config.boot.initrd.systemd.package.util-linux}/bin/flock";
         };
         services.udev.packages = [ cfgZfs.package ]; # to hook zvol naming, in stage 1
       };
diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
index 6b9e325b3639..f8c496668840 100644
--- a/nixos/tests/zfs.nix
+++ b/nixos/tests/zfs.nix
@@ -7,6 +7,12 @@
 let
   inherit (pkgs) lib;
 
+  serialDevice =
+    (import ../lib/qemu-common.nix {
+      inherit lib;
+      inherit (pkgs) stdenv;
+    }).qemuSerialDevice;
+
   makeZfsTest =
     {
       kernelPackages,
@@ -505,4 +511,172 @@ in
         server.fail("journalctl -b | grep -i 'ordering cycle'")
       '';
   };
+
+  keyring-credentials = runTest {
+    name = "zfs-keyring-credentials";
+
+    nodes.machine =
+      { config, pkgs, ... }:
+      {
+        virtualisation = {
+          emptyDiskImages = [
+            4096
+            4096
+          ];
+          useBootLoader = true;
+          useEFIBoot = true;
+        };
+        boot.loader.systemd-boot.enable = true;
+        boot.loader.timeout = 0;
+        boot.loader.efi.canTouchEfiVariables = true;
+        networking.hostId = "deadbeef";
+        # Only enable ZFS directly on the parent node (for pool setup) so that
+        # stage1ToStage2 and stage1PerDataset exercise importInInitrd auto-enabling it.
+        boot.supportedFilesystems.zfs = lib.mkIf (!config.isSpecialisation) true;
+        boot.zfs.devNodes = "/dev/disk/by-uuid";
+        boot.zfs.forceImportRoot = false;
+        environment.systemPackages = [ pkgs.parted ];
+
+        specialisation.stage1Shared.configuration = {
+          boot.zfs.keyringKeyName = "zfs";
+          boot.zfs.pools.pool1.importInInitrd = true;
+          boot.zfs.pools.pool2.importInInitrd = true;
+          virtualisation.fileSystems."/mnt/pool1-noauto" = {
+            device = "pool1/noauto";
+            fsType = "zfs";
+            options = [ "noauto" ];
+          };
+        };
+
+        specialisation.stage1ToStage2.configuration = {
+          boot.zfs.keyringKeyName = "zfs";
+          boot.zfs.pools.pool1.importInInitrd = true;
+          boot.zfs.extraPools = [ "pool2" ];
+        };
+
+        specialisation.stage1PerDataset.configuration = {
+          boot.zfs.useKeyringForCredentials = true;
+          boot.zfs.pools.pool1.importInInitrd = true;
+          boot.zfs.pools.pool2.importInInitrd = true;
+        };
+      };
+
+    testScript =
+      { nodes, ... }:
+      let
+        stage1Shared = nodes.machine.specialisation.stage1Shared.configuration.system.build.toplevel;
+        stage1ToStage2 = nodes.machine.specialisation.stage1ToStage2.configuration.system.build.toplevel;
+        stage1PerDataset =
+          nodes.machine.specialisation.stage1PerDataset.configuration.system.build.toplevel;
+      in
+      # python
+      ''
+        machine.wait_for_unit("multi-user.target")
+        machine.succeed(
+            "parted --script /dev/vdb mklabel msdos",
+            "parted --script /dev/vdb -- mkpart primary 1024M -1s",
+            "parted --script /dev/vdc mklabel msdos",
+            "parted --script /dev/vdc -- mkpart primary 1024M -1s",
+        )
+
+        with subtest("two stage-1 pools share cached passphrase with retry and fallback"):
+            machine.succeed(
+                "echo sharedpass | zpool create -O encryption=aes-256-gcm -O keyformat=passphrase pool1 /dev/vdb1",
+                "zfs create -o mountpoint=legacy pool1/noauto",
+                "echo sharedpass | zpool create -O encryption=aes-256-gcm -O keyformat=passphrase pool2 /dev/vdc1",
+                "echo otherpass | zfs create -o encryption=aes-256-gcm -o keyformat=passphrase pool2/other",
+                "${stage1Shared}/bin/switch-to-configuration boot",
+                "sync",
+                "zpool export pool1",
+                "zpool export pool2",
+            )
+            machine.crash()
+            machine.start()
+            # Submit an empty line, then mistype once, then enter the shared passphrase.
+            # The second pool must unlock without another prompt via --accept-cached --multiple.
+            # Wait only on the prompt line to avoid reordering races with journald stderr.
+            machine.wait_for_console_text("Starting password query on /dev/${serialDevice}.")
+            machine.send_console("\n")
+            machine.wait_for_console_text("Starting password query on /dev/${serialDevice}.")
+            machine.send_console("wrongpass\n")
+            machine.wait_for_console_text("Starting password query on /dev/${serialDevice}.")
+            machine.send_console("sharedpass\n")
+            # pool2/other uses a different passphrase, so it must fall back to a prompt.
+            machine.wait_for_console_text("Starting password query on /dev/${serialDevice}.")
+            machine.send_console("otherpass\n")
+            machine.wait_for_unit("multi-user.target")
+            console_log = machine.get_console_log()
+            assert console_log.count("Starting password query on /dev/${serialDevice}.") == 4
+            assert "Enter key for pool2/other:" in console_log
+            # Empty Enter, wrongpass, and the pool2/other fallback must each print
+            # "Incorrect key" once; earlier failed cached keys must stay quiet.
+            assert console_log.count("Incorrect key") == 3
+            assert console_log.count("Incorrect key provided for 'pool2/other'") == 1
+            machine.succeed(
+                "zfs get -Ho value keystatus pool1 | grep -Fx available",
+                "zfs get -Ho value keystatus pool2 | grep -Fx available",
+                "zfs get -Ho value keystatus pool2/other | grep -Fx available",
+                "mountpoint -q /pool1",
+                "mountpoint -q /pool2",
+                "mountpoint -q /pool2/other",
+                "test \"$(stat -c %a /run/zfs-load-key.lock)\" = 600",
+            )
+            machine.fail("mountpoint -q /mnt/pool1-noauto")
+            machine.succeed(
+                "mkdir -p /mnt/pool1-noauto",
+                "mount /mnt/pool1-noauto",
+                "mountpoint -q /mnt/pool1-noauto",
+            )
+            machine.fail("journalctl -b | grep -i 'ordering cycle'")
+
+        with subtest("stage-1 cached passphrase unlocks stage-2 extraPool"):
+            machine.succeed(
+                "zfs destroy pool2/other",
+                "${stage1ToStage2}/bin/switch-to-configuration boot",
+                "sync",
+                "zpool export pool1",
+                "zpool export pool2",
+            )
+            machine.crash()
+            machine.start()
+            # Enter the passphrase only once in stage 1; pool2 unlocks in stage 2.
+            machine.wait_for_console_text("Starting password query on /dev/${serialDevice}.")
+            machine.send_console("sharedpass\n")
+            machine.wait_for_unit("multi-user.target")
+            assert machine.get_console_log().count("Starting password query on /dev/${serialDevice}.") == 1
+            machine.succeed(
+                "systemctl is-active zfs-import-pool2.service",
+                "zfs get -Ho value keystatus pool1 | grep -Fx available",
+                "zfs get -Ho value keystatus pool2 | grep -Fx available",
+                "mountpoint -q /pool1",
+                "mountpoint -q /pool2",
+            )
+            machine.fail("journalctl -b | grep -i 'ordering cycle'")
+
+        with subtest("per-dataset keyring mode prompts separately per dataset"):
+            machine.succeed(
+                "echo sharedpass | zfs create -o encryption=aes-256-gcm -o keyformat=passphrase pool2/same",
+                "${stage1PerDataset}/bin/switch-to-configuration boot",
+                "sync",
+                "zpool export pool1",
+                "zpool export pool2",
+            )
+            machine.crash()
+            machine.start()
+            for _ in range(3):
+                machine.wait_for_console_text("Starting password query on /dev/${serialDevice}.")
+                machine.send_console("sharedpass\n")
+            machine.wait_for_unit("multi-user.target")
+            assert machine.get_console_log().count("Starting password query on /dev/${serialDevice}.") == 3
+            machine.succeed(
+                "zfs get -Ho value keystatus pool1 | grep -Fx available",
+                "zfs get -Ho value keystatus pool2 | grep -Fx available",
+                "zfs get -Ho value keystatus pool2/same | grep -Fx available",
+                "mountpoint -q /pool1",
+                "mountpoint -q /pool2",
+                "mountpoint -q /pool2/same",
+            )
+            machine.fail("journalctl -b | grep -i 'ordering cycle'")
+      '';
+  };
 }
