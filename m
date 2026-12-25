From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/etc-overlay: mount /etc via nixos-init
Date: Fri, 25 Dec 2026 16:47:50 +0000
Message-ID: <607292.patch.91e10b2b337c@nixpkgs.nixlore.dev>
In-Reply-To: <607292@nixpkgs.nixlore.dev>
References: <607292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607292/commits/91e10b2b337c97d13a641139e2c6acafa2025b29
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the /etc overlay with the new mount API in nixos-init, in the initrd
and on switch.
---
 .../manual/development/etc-overlay.section.md |   2 +-
 .../modules/system/activation/nixos-init.nix  |   1 +
 nixos/modules/system/boot/systemd/initrd.nix  |   2 -
 nixos/modules/system/etc/etc-activation.nix   | 172 ++-----
 nixos/modules/system/etc/etc.nix              | 124 +----
 .../activation/etc-overlay-immutable.nix      |  63 ++-
 .../tests/activation/etc-overlay-mutable.nix  |  90 +++-
 pkgs/by-name/ni/nixos-init/Cargo.toml         |   2 +-
 pkgs/by-name/ni/nixos-init/README.md          |  12 +-
 pkgs/by-name/ni/nixos-init/package.nix        |   4 +-
 pkgs/by-name/ni/nixos-init/src/config.rs      |   2 +
 pkgs/by-name/ni/nixos-init/src/etc_overlay.rs | 478 ++++++++++++++----
 pkgs/by-name/ni/nixos-init/src/find_etc.rs    |  48 --
 pkgs/by-name/ni/nixos-init/src/lib.rs         |   4 +-
 pkgs/by-name/ni/nixos-init/src/main.rs        |   8 +-
 pkgs/by-name/ni/nixos-init/src/proc_mounts.rs |  85 +++-
 16 files changed, 643 insertions(+), 454 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nixos-init/src/find_etc.rs

diff --git a/nixos/doc/manual/development/etc-overlay.section.md b/nixos/doc/manual/development/etc-overlay.section.md
index dcbc49028df2..02bd67ebc16c 100644
--- a/nixos/doc/manual/development/etc-overlay.section.md
+++ b/nixos/doc/manual/development/etc-overlay.section.md
@@ -1,7 +1,7 @@
 # `/etc` via overlay filesystem {#sec-etc-overlay}
 
 ::: {.note}
-This is experimental and requires a kernel version >= 6.6 because it uses
+This is experimental and requires a kernel version >= 6.15 because it uses
 new overlay features and relies on the new mount API.
 :::
 
diff --git a/nixos/modules/system/activation/nixos-init.nix b/nixos/modules/system/activation/nixos-init.nix
index 1838b4330d07..d70e7d8aa8a6 100644
--- a/nixos/modules/system/activation/nixos-init.nix
+++ b/nixos/modules/system/activation/nixos-init.nix
@@ -37,6 +37,7 @@ in
         // lib.optionalAttrs config.system.etc.overlay.enable {
           etc_metadata_image = config.system.build.etcMetadataImage;
           etc_basedir = config.system.build.etcBasedir;
+          etc_overlay_mutable = config.system.etc.overlay.mutable;
         };
       };
     }
diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index a89f30e65500..0be3acc80c6c 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -638,8 +638,6 @@ in
 
         # Resolving sysroot symlinks without code exec
         "${config.system.nixos-init.package}/bin/resolve-in-root"
-        # Find the etc paths
-        "${config.system.nixos-init.package}/bin/find-etc"
       ]
       ++ lib.optionals config.system.nixos-init.enable [
         "${config.system.nixos-init.package}/bin/initrd-init"
diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
index 0f43a05c4e56..2132f34f7391 100644
--- a/nixos/modules/system/etc/etc-activation.nix
+++ b/nixos/modules/system/etc/etc-activation.nix
@@ -4,6 +4,10 @@
   ...
 }:
 
+let
+  initrdUtilLinux = config.boot.initrd.systemd.package.util-linux;
+in
+
 {
 
   imports = [ ./etc.nix ];
@@ -28,10 +32,8 @@
           message = "`!system.etc.overlay.mutable` requires `systemd.sysusers.enable` or `services.userborn.enable`";
         }
         {
-          assertion =
-            (config.system.switch.enable)
-            -> (lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.6");
-          message = "switchable systems with `system.etc.overlay.enable` require a newer kernel, at least version 6.6";
+          assertion = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.15";
+          message = "`system.etc.overlay.enable` requires a newer kernel, at least version 6.15";
         }
       ];
 
@@ -46,133 +48,45 @@
       ];
 
       boot.initrd.systemd = {
-        storePaths = lib.mkIf config.system.etc.overlay.mutable [
-          "${config.system.nixos-init.package}/bin/clear-etc-opaque"
+        storePaths = [
+          "${config.system.nixos-init.package}/bin/initrd-etc-overlay"
+          # Only known at runtime whether file-backed erofs works.
+          "${initrdUtilLinux}/bin/losetup"
         ];
-        mounts = [
-          {
-            where = "/run/nixos-etc-metadata";
-            what = "/etc-metadata-image";
-            type = "erofs";
-            options = "loop,ro,nodev,nosuid";
-            unitConfig = {
-              # Since this unit depends on the nix store being mounted, it cannot
-              # be a dependency of local-fs.target, because if it did, we'd have
-              # local-fs.target ordered after the nix store mount which would cause
-              # things like network.target to only become active after the nix store
-              # has been mounted.
-              # This breaks for instance setups where sshd needs to be up before
-              # any encrypted disks can be mounted.
-              DefaultDependencies = false;
-              RequiresMountsFor = [
-                "/sysroot/nix/store"
-              ];
-              # find-etc only creates this symlink for a NixOS init. For a
-              # non-NixOS init= (e.g. init=/bin/sh) it is absent, so skip the
-              # mount instead of failing the whole initrd.
-              ConditionPathExists = "/etc-metadata-image";
-            };
-            requires = [
-              config.boot.initrd.systemd.services.initrd-find-etc.name
-            ];
-            after = [
-              config.boot.initrd.systemd.services.initrd-find-etc.name
-            ];
-            requiredBy = [ "initrd-fs.target" ];
-            before = [ "initrd-fs.target" ];
-          }
-          {
-            where = "/sysroot/etc";
-            what = "overlay";
-            type = "overlay";
-            options = lib.concatStringsSep "," (
-              [
-                "nodev"
-                "nosuid"
-                "relatime"
-                "redirect_dir=on"
-                "metacopy=on"
-                "lowerdir=/run/nixos-etc-metadata::/etc-basedir"
-              ]
-              ++ lib.optionals config.system.etc.overlay.mutable [
-                "rw"
-                "upperdir=/sysroot/.rw-etc/upper"
-                "workdir=/sysroot/.rw-etc/work"
-              ]
-              ++ lib.optionals (!config.system.etc.overlay.mutable) [
-                "ro"
-              ]
-            );
-            requiredBy = [ "initrd-fs.target" ];
-            before = [ "initrd-fs.target" ];
-            requires = [
-              config.boot.initrd.systemd.services.initrd-find-etc.name
-            ]
-            ++ lib.optionals config.system.etc.overlay.mutable [
-              config.boot.initrd.systemd.services."rw-etc".name
-            ];
-            after = [
-              config.boot.initrd.systemd.services.initrd-find-etc.name
+        # Applies to all mounts below /sysroot/etc, which the overlay would hide.
+        # systemd only orders them after mount units above them.
+        units."sysroot-etc-.mount" = {
+          overrideStrategy = "asDropin";
+          text = ''
+            [Unit]
+            After=${config.boot.initrd.systemd.services.initrd-etc-overlay.name}
+          '';
+        };
+        services.initrd-etc-overlay = {
+          description = "Mount the /etc overlay";
+          requiredBy = [ "initrd-fs.target" ];
+          before = [
+            "initrd-fs.target"
+            "shutdown.target"
+          ];
+          conflicts = [ "shutdown.target" ];
+          path = [
+            config.system.nixos-init.package
+            initrdUtilLinux
+          ];
+          unitConfig = {
+            DefaultDependencies = false;
+            RequiresMountsFor = [
+              "/sysroot/nix/store"
             ]
-            ++ lib.optionals config.system.etc.overlay.mutable [
-              config.boot.initrd.systemd.services."rw-etc".name
-            ];
-            unitConfig = {
-              RequiresMountsFor = [
-                "/sysroot/nix/store"
-                "/run/nixos-etc-metadata"
-              ];
-              DefaultDependencies = false;
-              # Skip for a non-NixOS init=, see the metadata mount above.
-              ConditionPathExists = "/etc-basedir";
-            };
-          }
-        ];
-        services = lib.mkMerge [
-          (lib.mkIf config.system.etc.overlay.mutable {
-            rw-etc = {
-              requiredBy = [ "initrd-fs.target" ];
-              before = [ "initrd-fs.target" ];
-              unitConfig = {
-                DefaultDependencies = false;
-                RequiresMountsFor = [
-                  "/sysroot"
-                  # Needed so we can clear stale opaque markers from the
-                  # upperdir based on the contents of the new metadata layer
-                  # before the overlay is mounted.
-                  "/run/nixos-etc-metadata"
-                ];
-                # Skip for a non-NixOS init=, see the metadata mount above.
-                ConditionPathExists = "/etc-metadata-image";
-              };
-              serviceConfig = {
-                Type = "oneshot";
-                ExecStart = [
-                  "/bin/mkdir -p -m 0755 /sysroot/.rw-etc/upper /sysroot/.rw-etc/work"
-                  "${config.system.nixos-init.package}/bin/clear-etc-opaque /run/nixos-etc-metadata /sysroot/.rw-etc/upper"
-                ];
-              };
-            };
-          })
-          {
-            initrd-find-etc = {
-              description = "Find the path to the etc metadata image and based dir";
-              before = [ "shutdown.target" ];
-              conflicts = [ "shutdown.target" ];
-              requiredBy = [ "initrd.target" ];
-              path = [ config.system.nixos-init.package ];
-              unitConfig = {
-                DefaultDependencies = false;
-                RequiresMountsFor = "/sysroot/nix/store";
-              };
-              serviceConfig = {
-                Type = "oneshot";
-                RemainAfterExit = true;
-                ExecStart = "${config.system.nixos-init.package}/bin/find-etc";
-              };
-            };
-          }
-        ];
+            ++ lib.optional config.system.etc.overlay.mutable "/sysroot/.rw-etc";
+          };
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+            ExecStart = "${config.system.nixos-init.package}/bin/initrd-etc-overlay";
+          };
+        };
       };
 
     })
diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index d680e7215c9c..0b12bf07aff5 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -258,117 +258,13 @@ in
 
     system.build.etc = etc;
     system.build.etcActivationCommands =
-      let
-        etcOverlayOptions = lib.concatStringsSep "," (
-          [
-            "relatime"
-            "redirect_dir=on"
-            "metacopy=on"
-          ]
-          ++ lib.optionals config.system.etc.overlay.mutable [
-            "upperdir=/.rw-etc/upper"
-            "workdir=/.rw-etc/work"
-          ]
-        );
-      in
       if config.system.etc.overlay.enable then
-        #bash
         ''
-          # This script atomically remounts /etc when switching configuration.
-          # On a (re-)boot this should not run because /etc is mounted via a
-          # systemd mount unit instead.
-          # The activation script can also be called in cases where we didn't have
-          # an initrd though, like for instance when using  nixos-enter,
-          # so we cannot assume that /etc has already been mounted.
-          #
-          # To a large extent this mimics what composefs does. Because
-          # it's relatively simple, however, we avoid the composefs dependency.
-          # Since this script is not idempotent, it should not run when etc hasn't
-          # changed.
-          if [[ ! $IN_NIXOS_SYSTEMD_STAGE1 ]] && [[ "${config.system.build.etc}/etc" != "$(readlink -f /run/current-system/etc)" ]]; then
-            echo "remounting /etc..."
-
-            ${lib.optionalString config.system.etc.overlay.mutable ''
-              # These directories are usually created in initrd,
-              # but we need to create them here when we're called directly,
-              # for instance by nixos-enter
-              mkdir --parents /.rw-etc/upper /.rw-etc/work
-              chmod 0755 /.rw-etc /.rw-etc/upper /.rw-etc/work
-            ''}
-
-            tmpMetadataMount=$(TMPDIR="/run" mktemp --directory -t nixos-etc-metadata.XXXXXXXXXX)
-            mount --type erofs --options ro,nodev,nosuid ${config.system.build.etcMetadataImage} "$tmpMetadataMount"
-
-            ${lib.optionalString config.system.etc.overlay.mutable ''
-              # Clear stale opaque markers from the upperdir so that lowerdir
-              # entries added by the new generation are not hidden.
-              # See https://github.com/NixOS/nixpkgs/issues/505475
-              ${config.system.nixos-init.package}/bin/clear-etc-opaque "$tmpMetadataMount" /.rw-etc/upper
-            ''}
-
-            # There was no previous /etc mounted. This happens when we're called
-            # directly without an initrd, like with nixos-enter.
-            if ! mountpoint -q /etc; then
-              mount --type overlay \
-                --options nodev,nosuid,lowerdir="$tmpMetadataMount"::${config.system.build.etcBasedir},${etcOverlayOptions} \
-                overlay /etc
-            else
-              # Mount the new /etc overlay to a temporary private mount.
-              # This needs the indirection via a private bind mount because you
-              # cannot move shared mounts.
-              tmpEtcMount=$(TMPDIR="/run" mktemp --directory -t nixos-etc.XXXXXXXXXX)
-              mount --bind --make-private "$tmpEtcMount" "$tmpEtcMount"
-              mount --type overlay \
-                --options nodev,nosuid,lowerdir="$tmpMetadataMount"::${config.system.build.etcBasedir},${etcOverlayOptions} \
-                overlay "$tmpEtcMount"
-
-              # Before moving the new /etc overlay under the old /etc, we have to
-              # move mounts on top of /etc to the new /etc mountpoint.
-              findmnt /etc --submounts --list --noheading --kernel --output TARGET | while read -r mountPoint; do
-                if [[ "$mountPoint" = "/etc" ]]; then
-                  continue
-                fi
-
-                tmpMountPoint="$tmpEtcMount/''${mountPoint:5}"
-                  ${
-                    if config.system.etc.overlay.mutable then
-                      ''
-                        if [[ -f "$mountPoint" ]]; then
-                          touch "$tmpMountPoint"
-                        elif [[ -d "$mountPoint" ]]; then
-                          mkdir -p "$tmpMountPoint"
-                        fi
-                      ''
-                    else
-                      ''
-                        if [[ ! -e "$tmpMountPoint" ]]; then
-                          echo "Skipping undeclared mountpoint in environment.etc: $mountPoint"
-                          continue
-                        fi
-                      ''
-                  }
-                mount --bind "$mountPoint" "$tmpMountPoint"
-              done
-
-              # Move the new temporary /etc mount underneath the current /etc mount.
-              mount --move --beneath "$tmpEtcMount" /etc
-
-              # Unmount the top /etc mount to atomically reveal the new mount.
-              umount --lazy --recursive /etc
-
-              # Unmount the temporary mount
-              umount --lazy "$tmpEtcMount"
-              rmdir "$tmpEtcMount"
-            fi
-
-            # Unmount old metadata mounts
-            findmnt --type erofs --list --kernel --output TARGET | while read -r mountPoint; do
-              if [[ ("$mountPoint" =~ ^/run/nixos-etc-metadata\..{10}$ || "$mountPoint" =~ ^/run/nixos-etc-metadata$ ) &&
-                    "$mountPoint" != "$tmpMetadataMount" ]]; then
-                umount --lazy "$mountPoint"
-                rmdir "$mountPoint"
-              fi
-            done
+          if [[ ! $IN_NIXOS_SYSTEMD_STAGE1 ]]; then
+            ${config.system.nixos-init.package}/bin/mount-etc-overlay \
+              ${config.system.build.etcMetadataImage} \
+              ${config.system.build.etcBasedir} \
+              ${lib.optionalString config.system.etc.overlay.mutable "/.rw-etc"}
           fi
         ''
       else
@@ -415,7 +311,15 @@ in
 
     system.build.etcMetadataImage =
       let
-        etcJson = pkgs.writeText "etc-json" (builtins.toJSON etc');
+        # mount-etc-overlay reads /etc/static to tell which generation is mounted.
+        static = {
+          target = "static";
+          source = "${etc}/etc";
+          mode = "symlink";
+          uid = 0;
+          gid = 0;
+        };
+        etcJson = pkgs.writeText "etc-json" (lib.toJSON (etc' ++ [ static ]));
         etcDump = pkgs.runCommandLocal "etc-dump" { } ''
           ${lib.getExe pkgs.buildPackages.python3} -P ${./build-composefs-dump.py} ${etcJson} > $out
         '';
diff --git a/nixos/tests/activation/etc-overlay-immutable.nix b/nixos/tests/activation/etc-overlay-immutable.nix
index f9739d0ae537..e556a956fc0f 100644
--- a/nixos/tests/activation/etc-overlay-immutable.nix
+++ b/nixos/tests/activation/etc-overlay-immutable.nix
@@ -44,6 +44,11 @@
       users.mutableUsers = false;
       time.timeZone = "Utc";
 
+      # The default writable store (overlayfs) does not support file-backed
+      # erofs. nix.enable=false because nix-daemon-init chowns the 9p store.
+      virtualisation.writableStore = false;
+      nix.enable = false;
+
       # The standard resolvconf service tries to write to /etc and crashes,
       # which makes nixos-rebuild exit uncleanly when switching into the new generation
       services.resolved.enable = true;
@@ -51,30 +56,43 @@
       environment.etc = {
         "mountpoint/.keep".text = "keep";
         "filemount".text = "keep";
+        "becomesdir" = {
+          text = "file";
+          mode = "0644";
+        };
+        "early/.keep".text = "";
       };
 
+      # Must end up on the overlay, not below it.
+      virtualisation.fileSystems."/etc/early" = {
+        fsType = "tmpfs";
+        neededForBoot = true;
+      };
+      # Without this delay the overlay can win the race by chance.
+      boot.initrd.systemd.services.initrd-etc-overlay.serviceConfig.ExecStartPre = "/bin/sleep 3";
+
       specialisation.new-generation.configuration = {
         environment.etc."newgen".text = "newgen";
+        environment.etc."becomesdir".enable = lib.mkForce false;
+        environment.etc."becomesdir/file".text = "file";
       };
       specialisation.newer-generation.configuration = {
         environment.etc."newergen".text = "newergen";
       };
     };
 
-  testScript = # python
+  testScript =
+    { nodes, ... }:
+    # python
     ''
       newergen = machine.succeed("realpath /run/current-system/specialisation/newer-generation/bin/switch-to-configuration").rstrip()
 
-      with subtest("/run/nixos-etc-metadata/ is mounted"):
-        print(machine.succeed("mountpoint /run/nixos-etc-metadata"))
-
-      with subtest("No temporary files leaked into stage 2"):
-        machine.succeed("[ ! -e /etc-metadata-image ]")
-        machine.succeed("[ ! -e /etc-basedir ]")
-
       with subtest("/etc is mounted as an overlay"):
         machine.succeed("findmnt --kernel --type overlay /etc")
 
+      with subtest("file systems below /etc needed for boot are visible"):
+        assert machine.succeed("stat -f -c %T /etc/early") == "tmpfs\n"
+
       with subtest("machine-id is set up without first-boot looping"):
         # The baked-in placeholder is an empty regular file; systemd overlays
         # /run/machine-id on top so the session has a valid ID while the
@@ -88,26 +106,35 @@
             "systemctl show -P ConditionResult systemd-machine-id-commit.service"
         ).strip() == "no"
 
+      with subtest("file-backed erofs fast path was used"):
+        machine.fail("journalctl -b -o cat | grep -F 'falling back to a loop device'")
+
       with subtest("modes work correctly"):
         machine.succeed("stat --format '%F' /etc/modetest | tee /dev/stderr | grep -q 'regular file'")
         machine.succeed("stat --format '%F' /etc/modetest2 | tee /dev/stderr | grep -q 'regular file'")
 
+      # The metadata layer is passed to overlayfs by fd, so it is not
+      # visible in the filesystem. Loop-mount the image to inspect it.
+      machine.succeed("mkdir -p /tmp/etc-metadata && mount -t erofs -o ro,loop ${nodes.machine.system.build.etcMetadataImage} /tmp/etc-metadata")
+
       with subtest("small regular files are inlined into the metadata image"):
         assert machine.succeed("cat /etc/inlinetest") == "inline-content\n"
         machine.succeed("stat --format '%a' /etc/inlinetest | tee /dev/stderr | grep -Eq '^640$'")
         # Inlined files are stored in the metadata erofs image, not redirected
         # to the basedir data layer, so they carry no overlay redirect xattr.
-        machine.fail("getfattr -h -n trusted.overlay.redirect /run/nixos-etc-metadata/inlinetest")
+        machine.fail("getfattr -h -n trusted.overlay.redirect /tmp/etc-metadata/inlinetest")
 
       with subtest("empty regular files are served from the metadata image"):
         assert machine.succeed("cat /etc/emptytest") == ""
         machine.succeed("stat --format '%F %s %a' /etc/emptytest | tee /dev/stderr | grep -Eq '^regular empty file 0 644$'")
-        machine.fail("getfattr -h -n trusted.overlay.redirect /run/nixos-etc-metadata/emptytest")
+        machine.fail("getfattr -h -n trusted.overlay.redirect /tmp/etc-metadata/emptytest")
 
       with subtest("large regular files are served from the basedir"):
         assert machine.succeed("wc -c < /etc/bigfile").strip() == "5000"
         assert machine.succeed("head -c 10 /etc/bigfile") == "aaaaaaaaaa"
-        machine.succeed("getfattr -h -n trusted.overlay.redirect /run/nixos-etc-metadata/bigfile")
+        machine.succeed("getfattr -h -n trusted.overlay.redirect /tmp/etc-metadata/bigfile")
+
+      machine.succeed("umount /tmp/etc-metadata")
 
       with subtest("direct symlinks point to the target without indirection"):
         assert machine.succeed("readlink -n /etc/localtime") == "/etc/zoneinfo/Utc"
@@ -139,6 +166,8 @@
         machine.succeed("mount -t tmpfs tmpfs /etc/mountpoint")
         machine.succeed("touch /etc/mountpoint/extra-file")
         machine.succeed("mount --bind /dev/null /etc/filemount")
+        # Does not fit into the new generation, which must not stop the rest.
+        machine.succeed("mount --bind /dev/null /etc/becomesdir")
 
         machine.succeed("/run/current-system/specialisation/new-generation/bin/switch-to-configuration switch")
 
@@ -148,17 +177,9 @@
         print(machine.succeed("ls /etc/mountpoint"))
         print(machine.succeed("stat /etc/mountpoint/extra-file"))
         print(machine.succeed("findmnt /etc/filemount"))
+        assert machine.succeed("cat /etc/becomesdir/file") == "file"
 
         machine.succeed(f"{newergen} switch")
-
-        tmpMounts = machine.succeed("find /run -maxdepth 1 -type d -regex '/run/nixos-etc\\..*'").rstrip()
-        print(tmpMounts)
-        metaMounts = machine.succeed("find /run -maxdepth 1 -type d -regex '/run/nixos-etc-metadata.*'").rstrip()
-        print(metaMounts)
-
-        numOfTmpMounts = len(tmpMounts.splitlines())
-        numOfMetaMounts = len(metaMounts.splitlines())
-        assert numOfTmpMounts == 0, f"Found {numOfTmpMounts} remaining tmpmounts"
-        assert numOfMetaMounts == 1, f"Found {numOfMetaMounts} remaining metamounts"
+        assert machine.succeed("cat /etc/newergen") == "newergen"
     '';
 }
diff --git a/nixos/tests/activation/etc-overlay-mutable.nix b/nixos/tests/activation/etc-overlay-mutable.nix
index d2673bb6264d..c011bfaf1b92 100644
--- a/nixos/tests/activation/etc-overlay-mutable.nix
+++ b/nixos/tests/activation/etc-overlay-mutable.nix
@@ -12,6 +12,10 @@
       system.etc.overlay.mutable = true;
 
       environment.etc = {
+        lowerfilemount = {
+          text = "";
+          mode = "0644";
+        };
         modetest = {
           text = "foo";
           mode = "300";
@@ -39,6 +43,26 @@
         };
       };
 
+      # The state on its own filesystem must be mounted before the initrd uses it.
+      virtualisation.emptyDiskImages = [ 256 ];
+      virtualisation.fileSystems."/.rw-etc" = {
+        device = "/dev/vdb";
+        fsType = "ext4";
+        autoFormat = true;
+        neededForBoot = true;
+      };
+      # Without this delay the mount can win the race by chance.
+      boot.initrd.systemd.services.delay-rw-etc = {
+        wantedBy = [ "sysroot-.rw\\x2detc.mount" ];
+        before = [ "sysroot-.rw\\x2detc.mount" ];
+        after = [ "sysroot-nix-store.mount" ];
+        unitConfig.DefaultDependencies = false;
+        serviceConfig = {
+          Type = "oneshot";
+          ExecStart = "/bin/sleep 3";
+        };
+      };
+
       specialisation.new-generation.configuration = {
         environment.etc."newgen".text = "newgen";
         # Regression test for https://github.com/NixOS/nixpkgs/issues/505475:
@@ -53,19 +77,15 @@
       };
     };
 
-  testScript = # python
+  testScript =
+    { nodes, ... }:
+    # python
     ''
       newergen = machine.succeed("realpath /run/current-system/specialisation/newer-generation/bin/switch-to-configuration").rstrip()
 
-      with subtest("/run/nixos-etc-metadata/ is mounted"):
-        print(machine.succeed("mountpoint /run/nixos-etc-metadata"))
-
-      with subtest("No temporary files leaked into stage 2"):
-        machine.succeed("[ ! -e /etc-metadata-image ]")
-        machine.succeed("[ ! -e /etc-basedir ]")
-
       with subtest("/etc is mounted as an overlay"):
         machine.succeed("findmnt --kernel --type overlay /etc")
+        machine.succeed("findmnt --noheadings /.rw-etc")
 
       with subtest("modes work correctly"):
         machine.succeed("stat --format '%F' /etc/modetest | tee /dev/stderr | grep -Eq '^regular file$'")
@@ -80,25 +100,37 @@
         machine.succeed("test -d /.rw-etc/upper/nixos")
         print(machine.succeed("getfattr -h -d -m 'trusted.overlay' /.rw-etc/upper/nixos 2>&1 || true"))
 
+      # The metadata layer is passed to overlayfs by fd, so it is not
+      # visible in the filesystem. Loop-mount the image to inspect it.
+      machine.succeed("mkdir -p /tmp/etc-metadata && mount -t erofs -o ro,loop ${nodes.machine.system.build.etcMetadataImage} /tmp/etc-metadata")
+
       with subtest("small regular files are inlined into the metadata image"):
         assert machine.succeed("cat /etc/inlinetest") == "inline-content\n"
         machine.succeed("stat --format '%a' /etc/inlinetest | tee /dev/stderr | grep -Eq '^640$'")
         # Inlined files are stored in the metadata erofs image, not redirected
         # to the basedir data layer, so they carry no overlay redirect xattr.
-        machine.fail("getfattr -h -n trusted.overlay.redirect /run/nixos-etc-metadata/inlinetest")
+        machine.fail("getfattr -h -n trusted.overlay.redirect /tmp/etc-metadata/inlinetest")
 
       with subtest("empty regular files are served from the metadata image"):
         assert machine.succeed("cat /etc/emptytest") == ""
         machine.succeed("stat --format '%F %s %a' /etc/emptytest | tee /dev/stderr | grep -Eq '^regular empty file 0 644$'")
-        machine.fail("getfattr -h -n trusted.overlay.redirect /run/nixos-etc-metadata/emptytest")
+        machine.fail("getfattr -h -n trusted.overlay.redirect /tmp/etc-metadata/emptytest")
 
       with subtest("large regular files are served from the basedir"):
         assert machine.succeed("wc -c < /etc/bigfile").strip() == "5000"
         assert machine.succeed("head -c 10 /etc/bigfile") == "aaaaaaaaaa"
-        machine.succeed("getfattr -h -n trusted.overlay.redirect /run/nixos-etc-metadata/bigfile")
+        machine.succeed("getfattr -h -n trusted.overlay.redirect /tmp/etc-metadata/bigfile")
+
+      machine.succeed("umount /tmp/etc-metadata")
+
+      with subtest("switching to the same generation does not remount"):
+        out = machine.succeed("/run/current-system/bin/switch-to-configuration test 2>&1")
+        assert "/etc is already up to date" in out, out
 
-      with subtest("switching to the same generation"):
+      with subtest("a switch restores /etc/static"):
+        machine.succeed("ln -sfn /nonexistent /etc/static")
         machine.succeed("/run/current-system/bin/switch-to-configuration test")
+        assert machine.succeed("readlink /etc/static") == "${nodes.machine.system.build.etc}/etc\n"
 
       with subtest("the initrd didn't get rebuilt"):
         machine.succeed("test /run/current-system/initrd -ef /run/current-system/specialisation/new-generation/initrd")
@@ -107,16 +139,26 @@
         machine.fail("stat /etc/newgen")
         machine.succeed("echo -n 'mutable' > /etc/mutable")
 
-        # Directory
+        # Users can mount things on paths that are not UTF-8.
+        machine.succeed(r"mkdir $'/tmp/\xff' && mount -t tmpfs tmpfs $'/tmp/\xff'")
+
+        # Directory submount, target only in upperdir.
         machine.succeed("mkdir /etc/mountpoint")
         machine.succeed("mount -t tmpfs tmpfs /etc/mountpoint")
         machine.succeed("touch /etc/mountpoint/extra-file")
 
-        # File
+        # File submount, target only in upperdir.
         machine.succeed("touch /etc/filemount")
         machine.succeed("mount --bind /dev/null /etc/filemount")
 
-        machine.succeed("/run/current-system/specialisation/new-generation/bin/switch-to-configuration switch")
+        # File submount, target only in lowerdir.
+        machine.succeed("mount --bind /dev/null /etc/lowerfilemount")
+
+        # RestrictSUIDSGID= makes openat2 fail with ENOSYS.
+        machine.succeed(
+            "systemd-run --wait --collect --pipe -p RestrictSUIDSGID=yes -- "
+            "/run/current-system/specialisation/new-generation/bin/switch-to-configuration switch"
+        )
 
         assert machine.succeed("cat /etc/newgen") == "newgen"
         assert machine.succeed("cat /etc/mutable") == "mutable"
@@ -133,20 +175,12 @@
         print(machine.succeed("findmnt /etc/mountpoint"))
         print(machine.succeed("stat /etc/mountpoint/extra-file"))
         print(machine.succeed("findmnt /etc/filemount"))
+        print(machine.succeed("findmnt /etc/lowerfilemount"))
+        machine.fail("test -e /.rw-etc/upper/lowerfilemount")
 
         machine.succeed(f"{newergen} switch")
         assert machine.succeed("cat /etc/newergen") == "newergen"
 
-        tmpMounts = machine.succeed("find /run -maxdepth 1 -type d -regex '/run/nixos-etc\\..*'").rstrip()
-        print(tmpMounts)
-        metaMounts = machine.succeed("find /run -maxdepth 1 -type d -regex '/run/nixos-etc-metadata.*'").rstrip()
-        print(metaMounts)
-
-        numOfTmpMounts = len(tmpMounts.splitlines())
-        numOfMetaMounts = len(metaMounts.splitlines())
-        assert numOfTmpMounts == 0, f"Found {numOfTmpMounts} remaining tmpmounts"
-        assert numOfMetaMounts == 1, f"Found {numOfMetaMounts} remaining metamounts"
-
       with subtest("stale opaque markers are cleared by initrd on boot (NixOS/nixpkgs#505475)"):
         # Simulate the bug precondition: an opaque /pam.d in the upperdir.
         # /pam.d is guaranteed to exist as a directory in the metadata layer.
@@ -154,11 +188,11 @@
         machine.succeed("setfattr -h -n trusted.overlay.opaque -v y /.rw-etc/upper/pam.d")
         machine.succeed("getfattr -h -n trusted.overlay.opaque /.rw-etc/upper/pam.d")
         # Also create a non-opaque upperdir directory that exists in the
-        # metadata layer, to ensure clear-etc-opaque tolerates the
-        # already-clear case.
+        # metadata layer, to ensure the cleanup tolerates the already-clear
+        # case.
         machine.succeed("mkdir -p /.rw-etc/upper/systemd")
 
-        # Reboot and verify the initrd rw-etc service cleared the opaque marker.
+        # Reboot and verify the initrd cleared the opaque marker.
         machine.shutdown()
         machine.start()
         machine.wait_for_unit("multi-user.target")
diff --git a/pkgs/by-name/ni/nixos-init/Cargo.toml b/pkgs/by-name/ni/nixos-init/Cargo.toml
index 3a947dc9b0b3..70c5413dfa95 100644
--- a/pkgs/by-name/ni/nixos-init/Cargo.toml
+++ b/pkgs/by-name/ni/nixos-init/Cargo.toml
@@ -8,7 +8,7 @@ anyhow = "1.0.98"
 log = "0.4.27"
 env_logger = { version = "0.11.8", default-features = false }
 pathrs = "0.2.2"
-rustix = { version = "1.1.3", features = ["fs"] }
+rustix = { version = "1.1.3", features = ["fs", "mount"] }
 serde = { version = "1.0.228", features = ["derive"] }
 serde_json = "1.0.145"
 bootspec = "2.0.0"
diff --git a/pkgs/by-name/ni/nixos-init/README.md b/pkgs/by-name/ni/nixos-init/README.md
index 96b50f3449ce..ec02cee056d0 100644
--- a/pkgs/by-name/ni/nixos-init/README.md
+++ b/pkgs/by-name/ni/nixos-init/README.md
@@ -49,12 +49,12 @@ closure. Currently nixos-init comes in at ~500 KiB.
 
 - `initrd-init`: Initializes the system on boot, setting up the tree for
   systemd to start.
-- `find-etc`: Finds the `/etc` paths in `/sysroot` so that the initrd doesn't
-  directly depend on the toplevel, reducing the need to rebuild the initrd on
-  every generation.
-- `clear-etc-opaque`: Clears stale `trusted.overlay.opaque` xattrs from the
-  mutable `/etc` overlay's upperdir before it is mounted, so that lowerdir
-  entries added by a new generation are not hidden.
+- `initrd-etc-overlay`: Mounts the `/etc` overlay onto `/sysroot/etc` from
+  the systemd initrd. Discovers the metadata image and base directory from
+  the booted generation's bootspec so the initrd does not depend on the
+  toplevel.
+- `mount-etc-overlay`: Mounts or atomically remounts the `/etc` overlay for
+  the running system. Called from the activation script and `nixos-enter`.
 - `resolve-in-root`: Figures out the canonical path inside a chroot.
 
 ## Future
diff --git a/pkgs/by-name/ni/nixos-init/package.nix b/pkgs/by-name/ni/nixos-init/package.nix
index 85d394e10485..5766db6d88ec 100644
--- a/pkgs/by-name/ni/nixos-init/package.nix
+++ b/pkgs/by-name/ni/nixos-init/package.nix
@@ -46,8 +46,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   binaries = [
     "initrd-init"
-    "find-etc"
-    "clear-etc-opaque"
+    "initrd-etc-overlay"
+    "mount-etc-overlay"
     "resolve-in-root"
     "env-generator"
   ];
diff --git a/pkgs/by-name/ni/nixos-init/src/config.rs b/pkgs/by-name/ni/nixos-init/src/config.rs
index fa5eea0d3605..dfe334c30b8b 100644
--- a/pkgs/by-name/ni/nixos-init/src/config.rs
+++ b/pkgs/by-name/ni/nixos-init/src/config.rs
@@ -14,6 +14,8 @@ pub struct Config {
     pub sh_binary: Option<String>,
     pub etc_basedir: Option<String>,
     pub etc_metadata_image: Option<String>,
+    #[serde(default)]
+    pub etc_overlay_mutable: bool,
 }
 
 impl Config {
diff --git a/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs b/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs
index a5c681ff0869..9106278187a5 100644
--- a/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs
+++ b/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs
@@ -1,64 +1,236 @@
 use std::{
     env, fs,
+    os::{
+        fd::{AsFd, AsRawFd, BorrowedFd, OwnedFd},
+        unix::fs::PermissionsExt,
+    },
     path::{Path, PathBuf},
 };
 
 use anyhow::{Context, Result, bail};
+use rustix::{
+    fs::{CWD, Mode, OFlags, mkdirat, openat, readlinkat},
+    io::Errno,
+    mount::{
+        FsMountFlags, FsOpenFlags, MountAttrFlags, MoveMountFlags, OpenTreeFlags, UnmountFlags,
+        fsconfig_create, fsconfig_set_fd, fsconfig_set_flag, fsconfig_set_string, fsmount, fsopen,
+        move_mount, open_tree, unmount,
+    },
+};
+
+use crate::{
+    SYSROOT_PATH, config::Config, find_init_in_prefix, proc_mounts::Mounts, resolve_in_prefix,
+    verify_init_is_nixos,
+};
 
 const OVERLAY_OPAQUE_XATTR: &str = "trusted.overlay.opaque";
 
-/// Entrypoint for the `clear-etc-opaque` binary.
-///
-/// When a directory is created in the mutable `/etc` overlay that does not yet
-/// exist in the lowerdir, overlayfs marks it opaque in the upperdir. This is
-/// correct at creation time, but becomes stale when a later generation adds
-/// entries under that same directory to the metadata layer: the opaque marker
-/// hides them.
-///
-/// This walks the (newly mounted) metadata layer and removes
-/// `trusted.overlay.opaque` from any upperdir directory that now has a
-/// directory counterpart in the lowerdir, turning it back into a merged view.
-/// Files the user placed in the upperdir remain visible (upperdir wins
-/// per-entry) and individual whiteouts are preserved; only the blanket hiding
-/// of lowerdir content is undone.
-///
-/// See <https://github.com/NixOS/nixpkgs/issues/505475>.
+pub struct EtcLayout {
+    pub etc: String,
+    pub metadata_image: String,
+    pub basedir: String,
+    pub rw: Option<RwLayout>,
+}
+
+/// The state of a mutable `/etc`, usually `/.rw-etc`.
+pub struct RwLayout {
+    pub root: PathBuf,
+}
+
+impl RwLayout {
+    fn upper(&self) -> PathBuf {
+        self.root.join("upper")
+    }
+
+    fn work(&self) -> PathBuf {
+        self.root.join("work")
+    }
+}
+
+/// Entrypoint for the `mount-etc-overlay` binary.
 ///
-/// Usage: `clear-etc-opaque <metadata-mount> <upperdir>`
-pub fn clear_etc_opaque() -> Result<()> {
+/// The activation script cannot reference its own toplevel, so it passes
+/// the layout on the command line.
+pub fn mount_etc_overlay() -> Result<()> {
     let args: Vec<String> = env::args().collect();
 
-    if args.len() != 3 {
-        bail!("Usage: {} <metadata-mount> <upperdir>", args[0]);
-    }
+    let layout = match args.len() {
+        3 | 4 => EtcLayout {
+            etc: "/etc".to_string(),
+            metadata_image: args[1].clone(),
+            basedir: args[2].clone(),
+            rw: args.get(3).map(|root| RwLayout {
+                root: PathBuf::from(root),
+            }),
+        },
+        _ => bail!("Usage: {} <metadata-image> <basedir> [<rw-state>]", args[0]),
+    };
 
-    let metadata_mount = PathBuf::from(&args[1]);
-    let upperdir = PathBuf::from(&args[2]);
+    setup_etc(&layout)
+}
 
-    if !upperdir.is_dir() {
-        // Nothing to clear (e.g. first boot before the upperdir is created).
+/// Entrypoint for the `initrd-etc-overlay` binary.
+///
+/// The layout comes from `init=` and bootspec so the initrd does not need
+/// to be rebuilt per generation.
+pub fn initrd_etc_overlay() -> Result<()> {
+    let init_in_sysroot =
+        find_init_in_prefix(SYSROOT_PATH).context("Failed to find init in sysroot")?;
+
+    // A non-NixOS init= (e.g. init=/bin/sh) has no etc metadata image. Skip
+    // mounting the overlay so initrd-init can switch root to the init directly.
+    let Ok(toplevel) = verify_init_is_nixos(SYSROOT_PATH, &init_in_sysroot) else {
         log::info!(
-            "Upperdir {} does not exist, nothing to clear.",
-            upperdir.display()
+            "{} is not a NixOS system, not setting up the etc overlay.",
+            init_in_sysroot.display()
         );
         return Ok(());
+    };
+
+    let config = Config::from_toplevel(&toplevel, SYSROOT_PATH)?;
+
+    let metadata_image = in_sysroot(
+        config
+            .etc_metadata_image
+            .as_deref()
+            .context("etc_metadata_image missing from bootspec")?,
+    )?;
+    let basedir = in_sysroot(
+        config
+            .etc_basedir
+            .as_deref()
+            .context("etc_basedir missing from bootspec")?,
+    )?;
+
+    setup_etc(&EtcLayout {
+        etc: format!("{SYSROOT_PATH}/etc"),
+        metadata_image,
+        basedir,
+        rw: config.etc_overlay_mutable.then(|| RwLayout {
+            root: Path::new(SYSROOT_PATH).join(".rw-etc"),
+        }),
+    })
+}
+
+fn in_sysroot(path: &str) -> Result<String> {
+    let resolved = resolve_in_prefix(SYSROOT_PATH, path)?;
+    Ok(Path::new(SYSROOT_PATH)
+        .join(resolved.strip_prefix("/")?)
+        .to_str()
+        .context("path is not UTF-8")?
+        .to_owned())
+}
+
+pub fn setup_etc(layout: &EtcLayout) -> Result<()> {
+    let mounts = Mounts::parse_from_proc_mounts()?;
+    let mounted = mounts.find_mountpoint(&layout.etc);
+    let live = mounted.is_some();
+
+    let meta = build_metadata(&layout.metadata_image)?;
+
+    if let Some(mounted) = mounted
+        && mounted.mntopts.mentions("upperdir=") == layout.rw.is_some()
+        && same_generation(meta.as_fd(), &layout.etc)
+    {
+        log::info!("{} is already up to date.", layout.etc);
+        return Ok(());
+    }
+
+    log::info!("Setting up {} overlay...", layout.etc);
+
+    if let Some(rw) = &layout.rw {
+        // The mode of the upperdir becomes the mode of /etc.
+        for dir in [rw.root.clone(), rw.upper(), rw.work()] {
+            fs::create_dir_all(&dir)
+                .with_context(|| format!("Failed to create {}", dir.display()))?;
+            fs::set_permissions(&dir, fs::Permissions::from_mode(0o755))
+                .with_context(|| format!("Failed to set the mode of {}", dir.display()))?;
+        }
+        remove_static_override(&rw.upper());
+        clear_opaque_markers(&fd_path(&meta), &rw.upper())?;
     }
 
-    clear_opaque_markers(&metadata_mount, &metadata_mount, &upperdir)
+    let ovl = build_overlay(meta.as_fd(), layout)?;
+    drop(meta);
+
+    if live {
+        transfer_submounts(&mounts, &layout.etc, ovl.as_fd(), layout.rw.is_some());
+
+        let etc_fd = open_tree(CWD, &layout.etc, OpenTreeFlags::empty())
+            .with_context(|| format!("Failed to open {}", layout.etc))?;
+        move_mount(
+            ovl.as_fd(),
+            "",
+            etc_fd.as_fd(),
+            "",
+            MoveMountFlags::MOVE_MOUNT_F_EMPTY_PATH
+                | MoveMountFlags::MOVE_MOUNT_T_EMPTY_PATH
+                | MoveMountFlags::MOVE_MOUNT_BENEATH,
+        )
+        .with_context(|| format!("Failed to move new overlay beneath {}", layout.etc))?;
+
+        unmount(&layout.etc, UnmountFlags::DETACH)
+            .with_context(|| format!("Failed to detach old {}", layout.etc))?;
+    } else {
+        fs::create_dir_all(&layout.etc)
+            .with_context(|| format!("Failed to create {}", layout.etc))?;
+        move_mount(
+            ovl.as_fd(),
+            "",
+            CWD,
+            &layout.etc,
+            MoveMountFlags::MOVE_MOUNT_F_EMPTY_PATH,
+        )
+        .with_context(|| format!("Failed to attach overlay at {}", layout.etc))?;
+    }
+
+    Ok(())
 }
 
-/// Recursively walk `current` (a subtree of `metadata_root`) and clear the
-/// opaque xattr from the corresponding directory in `upperdir`.
-fn clear_opaque_markers(metadata_root: &Path, current: &Path, upperdir: &Path) -> Result<()> {
-    let entries = fs::read_dir(current)
-        .with_context(|| format!("Failed to read directory {}", current.display()))?;
+/// Whether the mounted `etc` matches `meta`.
+///
+/// Both point `static` to the `etc` store path they were built from.
+fn same_generation(meta: BorrowedFd<'_>, etc: &str) -> bool {
+    let Ok(new) = readlinkat(meta, "static", Vec::new()) else {
+        return false;
+    };
+    fs::read_link(format!("{etc}/static"))
+        .is_ok_and(|mounted| mounted.as_os_str().as_encoded_bytes() == new.as_bytes())
+}
+
+/// Remove a user copy of the reserved `static` from the upperdir.
+///
+/// It would hide which generation is mounted.
+fn remove_static_override(upper: &Path) {
+    let path = upper.join("static");
+    let Ok(meta) = fs::symlink_metadata(&path) else {
+        return;
+    };
+    let removed = if meta.is_dir() {
+        fs::remove_dir_all(&path)
+    } else {
+        fs::remove_file(&path)
+    };
+    match removed {
+        Ok(()) => log::info!("Removed {} that shadowed /etc/static.", path.display()),
+        Err(err) => log::warn!("Failed to remove {}: {err}.", path.display()),
+    }
+}
+
+/// Clear stale opaque markers in the upperdir.
+///
+/// A directory created in the mutable `/etc` that does not exist in the
+/// metadata layer is opaque in the upperdir. Once a later generation adds
+/// entries below it, the marker hides them.
+///
+/// See <https://github.com/NixOS/nixpkgs/issues/505475>.
+fn clear_opaque_markers(metadata: &Path, upper: &Path) -> Result<()> {
+    let entries = fs::read_dir(metadata)
+        .with_context(|| format!("Failed to read directory {}", metadata.display()))?;
 
     for entry in entries {
         let entry =
-            entry.with_context(|| format!("Failed to read entry in {}", current.display()))?;
-
-        // Use the entry's own type info (no symlink following) so we only
-        // recurse into real directories of the metadata image.
+            entry.with_context(|| format!("Failed to read entry in {}", metadata.display()))?;
         if !entry
             .file_type()
             .with_context(|| format!("Failed to stat {}", entry.path().display()))?
@@ -67,62 +239,192 @@ fn clear_opaque_markers(metadata_root: &Path, current: &Path, upperdir: &Path) -
             continue;
         }
 
-        let path = entry.path();
-        let rel = path
-            .strip_prefix(metadata_root)
-            .context("Failed to strip metadata root prefix")?;
-        let target = upperdir.join(rel);
-
-        // Only act on real directories in the upperdir; an opaque marker on a
-        // non-directory would be meaningless and we must not follow symlinks
-        // out of the upperdir.
-        match fs::symlink_metadata(&target) {
-            Ok(meta) if meta.is_dir() => {
-                remove_opaque_xattr(&target);
-                // Only recurse when the upperdir also has this directory:
-                // deeper lowerdir directories without an upperdir counterpart
-                // cannot carry stale markers.
-                clear_opaque_markers(metadata_root, &path, upperdir)?;
-            }
-            // Missing or not a directory: nothing to do for this subtree.
-            _ => {}
+        let target = upper.join(entry.file_name());
+        if fs::symlink_metadata(&target).is_ok_and(|m| m.is_dir()) {
+            remove_opaque_xattr(&target);
+            clear_opaque_markers(&entry.path(), &target)?;
         }
     }
 
     Ok(())
 }
 
-/// Remove the `trusted.overlay.opaque` xattr from `path` if present.
 fn remove_opaque_xattr(path: &Path) {
-    // Check first instead of removing unconditionally: lremovexattr(2) reports
-    // a missing attribute as ENODATA, which std does not map to a stable
-    // io::ErrorKind, so distinguishing it from real errors is awkward.
     match xattr::get(path, OVERLAY_OPAQUE_XATTR) {
-        Ok(None) => return,
-        Ok(Some(_)) => {}
-        Err(err) => {
-            log::warn!(
-                "Failed to read {OVERLAY_OPAQUE_XATTR} on {}: {err}.",
+        Ok(None) => {}
+        Ok(Some(_)) => match xattr::remove(path, OVERLAY_OPAQUE_XATTR) {
+            Ok(()) => log::info!("Cleared stale opaque marker from {}.", path.display()),
+            // Not fatal, at worst some managed entries stay hidden.
+            Err(err) => log::warn!(
+                "Failed to remove {OVERLAY_OPAQUE_XATTR} from {}: {err}.",
                 path.display()
-            );
-            return;
+            ),
+        },
+        Err(err) => log::warn!(
+            "Failed to read {OVERLAY_OPAQUE_XATTR} on {}: {err}.",
+            path.display()
+        ),
+    }
+}
+
+fn build_metadata(image: &str) -> Result<OwnedFd> {
+    let attrs = MountAttrFlags::MOUNT_ATTR_RDONLY
+        | MountAttrFlags::MOUNT_ATTR_NODEV
+        | MountAttrFlags::MOUNT_ATTR_NOSUID;
+
+    match build_erofs(image, attrs) {
+        Ok(mnt) => Ok(mnt),
+        Err(Errno::NOTBLK) => {
+            log::info!("File-backed erofs not available, falling back to a loop device.");
+            let (loopdev, _guard) = attach_loop_device(image)?;
+            build_erofs(&loopdev, attrs)
+                .with_context(|| format!("Failed to mount erofs {image} via {loopdev}"))
+        }
+        Err(e) => Err(e).with_context(|| format!("Failed to mount erofs {image}")),
+    }
+}
+
+fn build_erofs(source: &str, attrs: MountAttrFlags) -> rustix::io::Result<OwnedFd> {
+    let fs = fsopen("erofs", FsOpenFlags::FSOPEN_CLOEXEC)?;
+    fsconfig_set_string(fs.as_fd(), "source", source)?;
+    // Set SB_RDONLY before get_tree so the block-device path opens RO.
+    fsconfig_set_flag(fs.as_fd(), "ro")?;
+    fsconfig_create(fs.as_fd())?;
+    fsmount(fs.as_fd(), FsMountFlags::FSMOUNT_CLOEXEC, attrs)
+}
+
+fn build_overlay(meta: BorrowedFd<'_>, layout: &EtcLayout) -> Result<OwnedFd> {
+    let fs = fsopen("overlay", FsOpenFlags::FSOPEN_CLOEXEC).context("fsopen overlay")?;
+
+    fsconfig_set_fd(fs.as_fd(), "lowerdir+", meta).context("fsconfig lowerdir+")?;
+    fsconfig_set_string(fs.as_fd(), "datadir+", &layout.basedir).context("fsconfig datadir+")?;
+    fsconfig_set_string(fs.as_fd(), "redirect_dir", "on").context("fsconfig redirect_dir")?;
+    fsconfig_set_string(fs.as_fd(), "metacopy", "on").context("fsconfig metacopy")?;
+    if let Some(rw) = &layout.rw {
+        // The old overlay keeps using the upperdir after a live switch, which
+        // index=on refuses.
+        fsconfig_set_string(fs.as_fd(), "index", "off").context("fsconfig index")?;
+        fsconfig_set_string(fs.as_fd(), "upperdir", rw.upper()).context("fsconfig upperdir")?;
+        fsconfig_set_string(fs.as_fd(), "workdir", rw.work()).context("fsconfig workdir")?;
+    }
+    fsconfig_create(fs.as_fd()).context("fsconfig create overlay")?;
+
+    let mut attrs = MountAttrFlags::MOUNT_ATTR_NODEV
+        | MountAttrFlags::MOUNT_ATTR_NOSUID
+        | MountAttrFlags::MOUNT_ATTR_RELATIME;
+    if layout.rw.is_none() {
+        attrs |= MountAttrFlags::MOUNT_ATTR_RDONLY;
+    }
+    fsmount(fs.as_fd(), FsMountFlags::FSMOUNT_CLOEXEC, attrs).context("fsmount overlay")
+}
+
+fn fd_path(fd: &OwnedFd) -> PathBuf {
+    PathBuf::from(format!("/proc/self/fd/{}", fd.as_raw_fd()))
+}
+
+/// Bind the submounts of the old `/etc` into the new overlay.
+///
+/// One that does not fit there must not keep the rest of `/etc` from being
+/// updated.
+fn transfer_submounts(mounts: &Mounts, etc: &str, ovl: BorrowedFd<'_>, mutable: bool) {
+    for rel in mounts.outermost_below(etc) {
+        let src = format!("{etc}/{rel}");
+        if let Err(err) = transfer_submount(&src, rel, ovl, mutable) {
+            log::warn!("Dropping submount {src}: {err:#}.");
         }
     }
+}
 
-    match xattr::remove(path, OVERLAY_OPAQUE_XATTR) {
-        Ok(()) => {
-            log::info!("Cleared stale opaque marker from {}.", path.display());
+fn transfer_submount(src: &str, rel: &str, ovl: BorrowedFd<'_>, mutable: bool) -> Result<()> {
+    // With what is mounted inside. Attaching that separately would also
+    // attach it to the old mount, which is a peer of its copy.
+    let tree = open_tree(
+        CWD,
+        src,
+        OpenTreeFlags::OPEN_TREE_CLONE
+            | OpenTreeFlags::OPEN_TREE_CLOEXEC
+            | OpenTreeFlags::AT_RECURSIVE,
+    )
+    .context("Failed to clone it")?;
+    let target = resolve_mountpoint(ovl, rel, src, mutable)?
+        .context("mountpoint to mount on does not exist in the new read-only /etc image")?;
+    move_mount(
+        tree.as_fd(),
+        "",
+        target.as_fd(),
+        "",
+        MoveMountFlags::MOVE_MOUNT_F_EMPTY_PATH | MoveMountFlags::MOVE_MOUNT_T_EMPTY_PATH,
+    )
+    .context("Failed to attach it to the new /etc")
+}
+
+/// Open or create the mountpoint for a submount inside the new overlay.
+///
+/// Uses `openat` rather than `openat2`, which systemd's `RestrictSUIDSGID=` blocks.
+fn resolve_mountpoint(
+    ovl: BorrowedFd<'_>,
+    rel: &str,
+    src: &str,
+    create: bool,
+) -> Result<Option<OwnedFd>> {
+    let is_dir = fs::symlink_metadata(src).map_or(true, |m| m.is_dir());
+    let mut cur = openat(ovl, c".", OFlags::PATH | OFlags::DIRECTORY, Mode::empty())
+        .context("Failed to reopen overlay root")?;
+    let mut it = rel.split('/').filter(|c| !c.is_empty()).peekable();
+
+    while let Some(comp) = it.next() {
+        let want_dir = it.peek().is_some() || is_dir;
+        if create {
+            if want_dir {
+                let _ = mkdirat(cur.as_fd(), comp, Mode::from_raw_mode(0o755));
+            } else {
+                // Without O_EXCL, O_WRONLY copies an existing file up into the upperdir.
+                let _ = openat(
+                    cur.as_fd(),
+                    comp,
+                    OFlags::CREATE | OFlags::EXCL | OFlags::WRONLY | OFlags::NOFOLLOW,
+                    Mode::from_raw_mode(0o644),
+                );
+            }
         }
-        Err(err) => {
-            // Don't abort the boot over this; the worst case is that some
-            // declaratively-managed /etc entries stay hidden, which is what
-            // would happen anyway without this fixup.
-            log::warn!(
-                "Failed to remove {OVERLAY_OPAQUE_XATTR} from {}: {err}.",
-                path.display()
-            );
+        let mut flags = OFlags::PATH | OFlags::NOFOLLOW;
+        if want_dir {
+            flags |= OFlags::DIRECTORY;
         }
+        cur = match openat(cur.as_fd(), comp, flags, Mode::empty()) {
+            Ok(fd) => fd,
+            Err(Errno::NOENT) if !create => return Ok(None),
+            Err(e) => {
+                return Err(e).with_context(|| format!("Failed to open {comp} in new /etc"));
+            }
+        };
     }
+    Ok(Some(cur))
+}
+
+/// Attach `image` to a loop device that clears itself once unused.
+fn attach_loop_device(image: &str) -> Result<(String, fs::File)> {
+    let out = std::process::Command::new("losetup")
+        .args(["--find", "--show", "--read-only", image])
+        .output()
+        .context("Failed to run losetup")?;
+    if !out.status.success() {
+        bail!(
+            "losetup failed: {}",
+            String::from_utf8_lossy(&out.stderr).trim()
+        );
+    }
+    let path = String::from_utf8(out.stdout)?.trim().to_string();
+
+    // Detaching a busy loop device only sets autoclear, so it goes away with
+    // the erofs mount. The guard keeps it busy until then.
+    let guard = fs::File::open(&path);
+    let _ = std::process::Command::new("losetup")
+        .args(["--detach", &path])
+        .status();
+    let guard = guard.with_context(|| format!("Failed to open loop device {path}"))?;
+
+    Ok((path, guard))
 }
 
 #[cfg(test)]
@@ -140,31 +442,23 @@ mod tests {
         let metadata = tempdir()?;
         let upper = tempdir()?;
 
-        // lowerdir gained nixos/sub in the new generation.
         fs::create_dir_all(metadata.path().join("nixos/sub"))?;
-        // upperdir has an opaque nixos/ from before.
-        fs::create_dir_all(upper.path().join("nixos"))?;
-        // upperdir directory without a lowerdir counterpart: we only clear
-        // markers where the lowerdir has a matching directory, so this one
-        // must stay opaque.
+        fs::create_dir_all(upper.path().join("nixos/sub"))?;
         fs::create_dir_all(upper.path().join("only-upper"))?;
 
-        // The build sandbox usually lacks CAP_SYS_ADMIN, so trusted.* xattrs
-        // cannot be set. Skip in that case rather than fail the build.
+        // trusted.* xattrs need CAP_SYS_ADMIN, which the build sandbox lacks.
         if xattr::set(upper.path().join("nixos"), OVERLAY_OPAQUE_XATTR, b"y").is_err() {
             eprintln!("skipping: cannot set trusted.* xattrs in this environment");
             return Ok(());
         }
+        xattr::set(upper.path().join("nixos/sub"), OVERLAY_OPAQUE_XATTR, b"y")?;
         xattr::set(upper.path().join("only-upper"), OVERLAY_OPAQUE_XATTR, b"y")?;
 
-        clear_opaque_markers(metadata.path(), metadata.path(), upper.path())?;
+        clear_opaque_markers(metadata.path(), upper.path())?;
 
         assert!(xattr::get(upper.path().join("nixos"), OVERLAY_OPAQUE_XATTR)?.is_none());
-        assert_eq!(
-            xattr::get(upper.path().join("only-upper"), OVERLAY_OPAQUE_XATTR)?.as_deref(),
-            Some(b"y".as_slice())
-        );
-
+        assert!(xattr::get(upper.path().join("nixos/sub"), OVERLAY_OPAQUE_XATTR)?.is_none());
+        assert!(xattr::get(upper.path().join("only-upper"), OVERLAY_OPAQUE_XATTR)?.is_some());
         Ok(())
     }
 }
diff --git a/pkgs/by-name/ni/nixos-init/src/find_etc.rs b/pkgs/by-name/ni/nixos-init/src/find_etc.rs
deleted file mode 100644
index d06f7bbb0114..000000000000
--- a/pkgs/by-name/ni/nixos-init/src/find_etc.rs
+++ /dev/null
@@ -1,48 +0,0 @@
-use std::{os::unix, path::Path};
-
-use anyhow::{Context, Result};
-
-use crate::config::Config;
-use crate::{SYSROOT_PATH, find_init_in_prefix, resolve_in_prefix, verify_init_is_nixos};
-
-/// Entrypoint for the `find-etc` binary.
-///
-/// Find the etc related paths in /sysroot.
-///
-/// This avoids needing a reference to the toplevel embedded in the initrd and thus reduces the
-/// need to re-build it.
-pub fn find_etc() -> Result<()> {
-    let init_in_sysroot =
-        find_init_in_prefix(SYSROOT_PATH).context("Failed to find init in sysroot")?;
-
-    // A non-NixOS init= (e.g. init=/bin/sh) has no etc metadata image. Skip
-    // without creating the symlinks: the etc-overlay mounts are gated on them
-    // and so skip too, and initrd-init switches root to the init directly.
-    let Ok(toplevel) = verify_init_is_nixos(SYSROOT_PATH, &init_in_sysroot) else {
-        log::info!(
-            "{} is not a NixOS system - not setting up the etc overlay.",
-            init_in_sysroot.display()
-        );
-        return Ok(());
-    };
-
-    let config = Config::from_toplevel(&toplevel, SYSROOT_PATH)?;
-
-    let basedir = config
-        .etc_basedir
-        .context("Failed to read etc_basedir from bootspec")?;
-    let etc_basedir =
-        Path::new(SYSROOT_PATH).join(resolve_in_prefix(SYSROOT_PATH, &basedir)?.strip_prefix("/")?);
-
-    let metadata_image = config
-        .etc_metadata_image
-        .context("Failed to read etc_metadata_image from bootspec")?;
-    let etc_metadata_image = Path::new(SYSROOT_PATH)
-        .join(resolve_in_prefix(SYSROOT_PATH, &metadata_image)?.strip_prefix("/")?);
-
-    unix::fs::symlink(etc_basedir, "/etc-basedir").context("Failed to link /etc-basedir")?;
-    unix::fs::symlink(etc_metadata_image, "/etc-metadata-image")
-        .context("Failed to link /etc-metadata-image")?;
-
-    Ok(())
-}
diff --git a/pkgs/by-name/ni/nixos-init/src/lib.rs b/pkgs/by-name/ni/nixos-init/src/lib.rs
index bbb4abdb829b..3854c5e5f538 100644
--- a/pkgs/by-name/ni/nixos-init/src/lib.rs
+++ b/pkgs/by-name/ni/nixos-init/src/lib.rs
@@ -2,7 +2,6 @@ mod activate;
 mod config;
 mod env_generator;
 mod etc_overlay;
-mod find_etc;
 mod fs;
 mod init;
 mod initrd_init;
@@ -17,8 +16,7 @@ use anyhow::{Context, Result, bail};
 pub use crate::{
     activate::activate,
     env_generator::env_generator,
-    etc_overlay::clear_etc_opaque,
-    find_etc::find_etc,
+    etc_overlay::{initrd_etc_overlay, mount_etc_overlay},
     init::init,
     initrd_init::initrd_init,
     path::{resolve_in_prefix, resolve_in_root},
diff --git a/pkgs/by-name/ni/nixos-init/src/main.rs b/pkgs/by-name/ni/nixos-init/src/main.rs
index 42a0d60fb126..f57355da3955 100644
--- a/pkgs/by-name/ni/nixos-init/src/main.rs
+++ b/pkgs/by-name/ni/nixos-init/src/main.rs
@@ -2,7 +2,9 @@ use std::{env, io::Write, os::fd::AsFd, process::ExitCode};
 
 use log::Level;
 
-use nixos_init::{clear_etc_opaque, env_generator, find_etc, initrd_init, resolve_in_root};
+use nixos_init::{
+    env_generator, initrd_etc_overlay, initrd_init, mount_etc_overlay, resolve_in_root,
+};
 
 fn main() -> ExitCode {
     let arg0 = env::args()
@@ -12,8 +14,8 @@ fn main() -> ExitCode {
 
     setup_logger();
     let entrypoint = match arg0.as_str() {
-        "clear-etc-opaque" => clear_etc_opaque,
-        "find-etc" => find_etc,
+        "mount-etc-overlay" => mount_etc_overlay,
+        "initrd-etc-overlay" => initrd_etc_overlay,
         "resolve-in-root" => resolve_in_root,
         "initrd-init" => initrd_init,
         "env-generator" => env_generator,
diff --git a/pkgs/by-name/ni/nixos-init/src/proc_mounts.rs b/pkgs/by-name/ni/nixos-init/src/proc_mounts.rs
index 3ab2d505144d..8cc0829c2aa7 100644
--- a/pkgs/by-name/ni/nixos-init/src/proc_mounts.rs
+++ b/pkgs/by-name/ni/nixos-init/src/proc_mounts.rs
@@ -1,4 +1,4 @@
-use std::fs;
+use std::{fs, path::Path};
 
 use anyhow::{Context, Result};
 
@@ -9,7 +9,7 @@ pub struct Mounts {
 #[derive(Debug)]
 pub struct Mount {
     _spec: String,
-    file: String,
+    pub file: String,
     _vfstype: String,
     pub mntopts: MntOpts,
 }
@@ -21,18 +21,19 @@ pub struct MntOpts {
 
 impl Mounts {
     pub fn parse_from_proc_mounts() -> Result<Self> {
-        let proc_mounts =
-            fs::read_to_string("/proc/mounts").context("Failed to read /proc/mounts")?;
-        Self::parse(&proc_mounts)
+        // Anyone can mount something with a path that is not UTF-8.
+        let proc_mounts = fs::read("/proc/mounts").context("Failed to read /proc/mounts")?;
+        Self::parse(&String::from_utf8_lossy(&proc_mounts))
     }
 
     fn parse(s: &str) -> Result<Self> {
         let mut inner = Vec::new();
         for line in s.lines() {
-            let mut split = line.split_whitespace();
+            // The first field can be empty.
+            let mut split = line.split(' ');
             let mount = Mount {
-                _spec: split.next().context("Failed to parse spec")?.to_string(),
-                file: split.next().context("Failed to parse file")?.to_string(),
+                _spec: unescape(split.next().context("Failed to parse spec")?),
+                file: unescape(split.next().context("Failed to parse file")?),
                 _vfstype: split.next().context("Failed to parse vfstype")?.to_string(),
                 mntopts: MntOpts::parse(split.next().context("Failed to parse mntopts")?),
             };
@@ -44,6 +45,36 @@ impl Mounts {
     pub fn find_mountpoint(&self, mountpoint: &str) -> Option<&Mount> {
         self.inner.iter().rev().find(|m| m.file == mountpoint)
     }
+
+    /// The outermost mountpoints below `path`, relative to it.
+    pub fn outermost_below(&self, path: &str) -> Vec<&str> {
+        let mut below: Vec<&Path> = self
+            .inner
+            .iter()
+            .filter_map(|m| Path::new(&m.file).strip_prefix(path).ok())
+            .filter(|rel| !rel.as_os_str().is_empty())
+            .collect();
+        // Compares components, so a path comes before what is below it.
+        below.sort();
+        let mut outermost: Vec<&Path> = Vec::new();
+        for rel in below {
+            if !outermost.last().is_some_and(|last| rel.starts_with(last)) {
+                outermost.push(rel);
+            }
+        }
+        outermost.iter().filter_map(|rel| rel.to_str()).collect()
+    }
+}
+
+/// Undo the escaping of ` `, `\t`, `\n`, `#` and `\` in `/proc/mounts`
+/// (`mangle()` in `fs/proc_namespace.c`).
+fn unescape(field: &str) -> String {
+    field
+        .replace("\\040", " ")
+        .replace("\\011", "\t")
+        .replace("\\012", "\n")
+        .replace("\\043", "#")
+        .replace("\\134", "\\")
 }
 
 impl MntOpts {
@@ -59,6 +90,10 @@ impl MntOpts {
     pub fn contains(&self, s: &str) -> bool {
         self.inner.contains(&s.to_string())
     }
+
+    pub fn mentions(&self, s: &str) -> bool {
+        self.inner.iter().any(|o| o.contains(s))
+    }
 }
 
 #[cfg(test)]
@@ -100,4 +135,38 @@ mod tests {
 
         Ok(())
     }
+
+    #[test]
+    fn finds_outermost_mountpoints() -> Result<()> {
+        let mounts = Mounts::parse(indoc! {r"
+            overlay /etc overlay ro 0 0
+            tmpfs /etc/nested/a tmpfs rw 0 0
+            tmpfs /etc/nested tmpfs rw 0 0
+            tmpfs /etc/nested-too tmpfs rw 0 0
+            tmpfs /etc/nested/a/b tmpfs rw 0 0
+            tmpfs /etc/with\040space tmpfs rw 0 0
+            tmpfs /etc/nested tmpfs rw 0 0
+            tmpfs /etcetera/x tmpfs rw 0 0
+        "})?;
+        assert_eq!(
+            mounts.outermost_below("/etc"),
+            ["nested", "nested-too", "with space"]
+        );
+        Ok(())
+    }
+
+    #[test]
+    fn parses_mounts_without_source() -> Result<()> {
+        let mounts = Mounts::parse(" /etc/mnt tmpfs rw 0 0\n")?;
+        assert!(mounts.find_mountpoint("/etc/mnt").is_some());
+        Ok(())
+    }
+
+    #[test]
+    fn unescapes_whitespace_in_paths() -> Result<()> {
+        let mounts =
+            Mounts::parse("tmpfs /etc/a\\040b\\011c\\012d\\043e\\134f\\134040 tmpfs rw 0 0\n")?;
+        assert!(mounts.find_mountpoint("/etc/a b\tc\nd#e\\f\\040").is_some());
+        Ok(())
+    }
 }
