From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] nixos/filesystems: remove boot.specialFileSystems
Date: Thu, 24 Dec 2026 09:06:21 +0000
Message-ID: <606823.patch.9692884bd338@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/9692884bd3387f0bd8da8b27284a9073bd510a78
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090621.mAlIuioa3X4rXPSb1zd_lXklsA1SCizBe7Lb-CXTz7s@z>

systemd already mounts the API file systems, so remounting them from the
activation script just duplicated systemd's mount table, and this was
already slightly out of sync.

The options that can be customised using nixos options now go into
/etc/fstab and systemd-remount-fs.service applies them at boot.
---
 .../development/activation-script.section.md  |   1 -
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/services/security/aesmd.nix     |   7 -
 .../system/activation/activation-script.nix   |  19 +--
 nixos/modules/system/boot/modprobe.nix        |   2 +-
 nixos/modules/system/boot/stage-2-init.sh     |   5 +-
 nixos/modules/system/boot/stage-2.nix         |   1 -
 nixos/modules/system/etc/etc-activation.nix   |   1 -
 nixos/modules/tasks/filesystems.nix           | 161 +++++++-----------
 nixos/tests/systemd-initrd-simple.nix         |  22 ++-
 pkgs/by-name/ni/nixos-enter/nixos-enter.sh    |   5 +-
 11 files changed, 93 insertions(+), 133 deletions(-)

diff --git a/nixos/doc/manual/development/activation-script.section.md b/nixos/doc/manual/development/activation-script.section.md
index 1763259245a6..da6b1e4526b5 100644
--- a/nixos/doc/manual/development/activation-script.section.md
+++ b/nixos/doc/manual/development/activation-script.section.md
@@ -45,7 +45,6 @@ do:
   excludes `/etc/passwd`, `/etc/group`, and `/etc/shadow` (which are managed by
   the `users` snippet)
 - `modprobe` sets the path to the `modprobe` binary for module auto-loading
-- `specialfs` is responsible for mounting filesystems like `/proc` and `sys`
 - `users` creates and removes users and groups by managing `/etc/passwd`,
   `/etc/group` and `/etc/shadow`. This also creates home directories
 - `usrbinenv` creates `/usr/bin/env`
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 6ea3575b55eb..51392f0dee79 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -67,6 +67,8 @@
   migrate move your state directory to `/var/lib/private/limnoria` and update
   your configuration to the new module.
 
+- The internal `boot.specialFileSystems` option has been removed. systemd mounts the API file systems (`/proc`, `/sys`, `/dev`, `/run` and so on). To change their mount options, define them in [](#opt-fileSystems), for example `fileSystems."/dev/shm"`. [](#opt-boot.devSize), [](#opt-boot.devShmSize) and [](#opt-boot.runSize) are now applied by `systemd-remount-fs` at boot instead of during activation, so changes take effect after a reboot and are not applied in containers.
+
 - [](#opt-services.mealie.settings) has a proper type now:
   - Booleans are coerced to `"true"` and `"false"` instead of `"1"` and `""`.
   - Values other than booleans, ints, strings, paths or packages will be rejected.
diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
index 4197a11fd373..64699601d31f 100644
--- a/nixos/modules/services/security/aesmd.nix
+++ b/nixos/modules/services/security/aesmd.nix
@@ -119,13 +119,6 @@ in
   };
 
   config = mkIf cfg.enable {
-    assertions = [
-      {
-        assertion = !(config.boot.specialFileSystems."/dev".options ? "noexec");
-        message = "SGX requires exec permission for /dev";
-      }
-    ];
-
     hardware.cpu.intel.sgx.provision.enable = true;
 
     systemd.services.aesmd =
diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 0473ffd8285c..529b7e96c953 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -283,6 +283,7 @@ in
 
     system.activationScripts.stdio = ""; # obsolete
     system.activationScripts.var = ""; # obsolete
+    system.activationScripts.specialfs = ""; # obsolete
 
     systemd.tmpfiles.rules = [
       "D /var/empty 0555 root root -"
@@ -310,24 +311,6 @@ in
         ''
     );
 
-    system.activationScripts.specialfs = ''
-      specialMount() {
-        local device="$1"
-        local mountPoint="$2"
-        local options="$3"
-        local fsType="$4"
-
-        if mountpoint -q "$mountPoint"; then
-          local options="remount,$options"
-        else
-          mkdir -p "$mountPoint"
-          chmod 0755 "$mountPoint"
-        fi
-        mount -t "$fsType" -o "$options" "$device" "$mountPoint"
-      }
-      source ${config.system.build.earlyMountScript}
-    '';
-
     systemd.user = lib.mkIf config.system.activatable {
       services.nixos-activation = {
         description = "Run user-specific NixOS activation";
diff --git a/nixos/modules/system/boot/modprobe.nix b/nixos/modules/system/boot/modprobe.nix
index 18c34f547c85..c8df4aa9cce9 100644
--- a/nixos/modules/system/boot/modprobe.nix
+++ b/nixos/modules/system/boot/modprobe.nix
@@ -89,7 +89,7 @@ in
 
     environment.systemPackages = [ pkgs.kmod ];
 
-    system.activationScripts.modprobe = stringAfter [ "specialfs" ] ''
+    system.activationScripts.modprobe = ''
       # Allow the kernel to find our wrapped modprobe (which searches
       # in the right location in the Nix store for kernel modules).
       # We need this when the kernel (or some module) auto-loads a
diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index cb7cec2afece..0710eda11c78 100755
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -50,7 +50,10 @@ if [ ! -e /proc/1 ]; then
         install -m 0755 -d "$mountPoint"
         mount -n -t "$fsType" -o "$options" "$device" "$mountPoint"
     }
-    source @earlyMountScript@
+    specialMount proc /proc nosuid,noexec,nodev proc
+    specialMount sysfs /sys nosuid,noexec,nodev sysfs
+    specialMount devtmpfs /dev nosuid,strictatime,mode=755 devtmpfs
+    specialMount tmpfs /run nosuid,nodev,strictatime,mode=755 tmpfs
 fi
 
 
diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
index 08d78ade44ea..d312750e7dbc 100644
--- a/nixos/modules/system/boot/stage-2.nix
+++ b/nixos/modules/system/boot/stage-2.nix
@@ -20,7 +20,6 @@ let
       inherit (config.boot) systemdExecutable stage2Greeting;
       nixStoreMountOpts = lib.concatStringsSep " " (map lib.escapeShellArg config.boot.nixStoreMountOpts);
       inherit useHostResolvConf;
-      inherit (config.system.build) earlyMountScript;
       path = lib.makeBinPath (
         [
           pkgs.coreutils
diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
index 0674cb2e9c0c..de57482ab3f7 100644
--- a/nixos/modules/system/etc/etc-activation.nix
+++ b/nixos/modules/system/etc/etc-activation.nix
@@ -14,7 +14,6 @@
       system.activationScripts.etc = lib.stringAfter [
         "users"
         "groups"
-        "specialfs"
       ] config.system.build.etcActivationCommands;
     }
 
diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 9a06dd0b6d41..e9e907403cdf 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -23,7 +23,6 @@ let
     mkMerge
     mkOption
     optional
-    optionalAttrs
     optionalString
     toposort
     types
@@ -243,15 +242,62 @@ let
 
     };
 
-  # Makes sequence of `specialMount device mountPoint options fsType` commands.
-  # `systemMount` should be defined in the sourcing script.
-  makeSpecialMounts =
-    mounts:
-    pkgs.writeText "mounts.sh" (
-      concatMapStringsSep "\n" (mount: ''
-        specialMount "${mount.device}" "${mount.mountPoint}" "${concatStringsSep "," mount.options}" "${mount.fsType}"
-      '') mounts
-    );
+  # Sync mount options with systemd's src/shared/mount-setup.c: mount_table.
+  # Only mount points where we differ from systemd's defaults are listed.
+  # systemd-remount-fs applies them to the API file systems.
+  runtimeFileSystems =
+    lib.mapAttrsToList
+      (
+        mountPoint: fs:
+        fs
+        // {
+          inherit mountPoint;
+          device = fs.fsType;
+          noCheck = true;
+        }
+      )
+      (
+        removeAttrs {
+          "/dev" = {
+            fsType = "devtmpfs";
+            options = [
+              "nosuid"
+              "strictatime"
+              "mode=755"
+              "size=${config.boot.devSize}"
+            ];
+          };
+          "/dev/shm" = {
+            fsType = "tmpfs";
+            options = [
+              "nosuid"
+              "nodev"
+              "strictatime"
+              "mode=1777"
+              "size=${config.boot.devShmSize}"
+            ];
+          };
+          "/run" = {
+            fsType = "tmpfs";
+            options = [
+              "nosuid"
+              "nodev"
+              "strictatime"
+              "mode=755"
+              "size=${config.boot.runSize}"
+            ];
+          };
+          # To hold secrets that shouldn't be written to disk
+          "/run/keys" = {
+            fsType = "ramfs";
+            options = [
+              "nosuid"
+              "nodev"
+              "mode=750"
+            ];
+          };
+        } (map (fs: fs.mountPoint) fileSystems)
+      );
 
   makeFstabEntries =
     let
@@ -325,6 +371,12 @@ in
 
 {
 
+  imports = [
+    (lib.mkRemovedOptionModule [ "boot" "specialFileSystems" ] ''
+      systemd mounts the API file systems. To change their mount options, define them in `fileSystems`, for example `fileSystems."/dev/shm"`.
+    '')
+  ];
+
   ###### interface
 
   options = {
@@ -388,16 +440,6 @@ in
       '';
     };
 
-    boot.specialFileSystems = mkOption {
-      default = { };
-      type = types.attrsOf (types.submodule coreFileSystemOpts);
-      apply = lib.filterAttrs (_: fs: fs.enable);
-      internal = true;
-      description = ''
-        Special filesystems that are mounted very early during boot.
-      '';
-    };
-
     boot.devSize = mkOption {
       default = "5%";
       example = "32m";
@@ -482,9 +524,6 @@ in
 
     # Export for use in other modules
     system.build.fileSystems = fileSystems;
-    system.build.earlyMountScript = makeSpecialMounts (toposort fsBefore (
-      attrValues config.boot.specialFileSystems
-    )).result;
 
     boot.supportedFilesystems = map (fs: fs.fsType) fileSystems;
 
@@ -515,6 +554,7 @@ in
 
         # Filesystems.
         ${makeFstabEntries fileSystems { }}
+        ${makeFstabEntries runtimeFileSystems { }}
 
         ${optionalString (config.swapDevices != [ ]) "# Swap devices."}
         ${flip concatMapStrings config.swapDevices (sw: "${sw.realDevice} none swap ${swapOptions sw}\n")}
@@ -538,81 +578,6 @@ in
       "z /run/keys 0750 root ${toString config.ids.gids.keys}"
     ];
 
-    # Sync mount options with systemd's src/core/mount-setup.c: mount_table.
-    boot.specialFileSystems = {
-      # To hold secrets that shouldn't be written to disk
-      "/run/keys" = {
-        fsType = "ramfs";
-        options = [
-          "nosuid"
-          "nodev"
-          "mode=750"
-        ];
-      };
-    }
-    // optionalAttrs (!config.boot.isContainer) {
-      # systemd-nspawn populates /sys by itself, and remounting it causes all
-      # kinds of weird issues (most noticeably, waiting for host disk device
-      # nodes).
-      "/sys" = {
-        fsType = "sysfs";
-        options = [
-          "nosuid"
-          "noexec"
-          "nodev"
-        ];
-      };
-    }
-    // optionalAttrs (!config.boot.isNspawnContainer) {
-      "/proc" = {
-        fsType = "proc";
-        options = [
-          "nosuid"
-          "noexec"
-          "nodev"
-        ];
-      };
-      "/run" = {
-        fsType = "tmpfs";
-        options = [
-          "nosuid"
-          "nodev"
-          "strictatime"
-          "mode=755"
-          "size=${config.boot.runSize}"
-        ];
-      };
-      "/dev" = {
-        fsType = "devtmpfs";
-        options = [
-          "nosuid"
-          "strictatime"
-          "mode=755"
-          "size=${config.boot.devSize}"
-        ];
-      };
-      "/dev/shm" = {
-        fsType = "tmpfs";
-        options = [
-          "nosuid"
-          "nodev"
-          "strictatime"
-          "mode=1777"
-          "size=${config.boot.devShmSize}"
-        ];
-      };
-      "/dev/pts" = {
-        fsType = "devpts";
-        options = [
-          "nosuid"
-          "noexec"
-          "mode=620"
-          "ptmxmode=0666"
-          "gid=${toString config.ids.gids.tty}"
-        ];
-      };
-    };
-
   };
 
 }
diff --git a/nixos/tests/systemd-initrd-simple.nix b/nixos/tests/systemd-initrd-simple.nix
index cadbd03f9aec..9f61f4aa5697 100644
--- a/nixos/tests/systemd-initrd-simple.nix
+++ b/nixos/tests/systemd-initrd-simple.nix
@@ -5,6 +5,17 @@
   nodes.machine = {
     testing.initrdBackdoor = true;
     virtualisation.fileSystems."/".autoResize = true;
+    virtualisation.fileSystems."/dev/shm" = {
+      fsType = "tmpfs";
+      options = [
+        "nosuid"
+        "nodev"
+        "noexec"
+        "size=16m"
+      ];
+    };
+    boot.devSize = "32m";
+    boot.runSize = "64m";
   };
 
   testScript =
@@ -13,6 +24,9 @@
     ''
       import subprocess
 
+      def mount_options(mountpoint):
+          return machine.succeed(f"findmnt --noheadings --output OPTIONS --mountpoint {mountpoint}").strip().split(",")
+
       with subtest("testing initrd backdoor"):
           machine.wait_for_unit("initrd.target")
           machine.succeed("systemctl status initrd-fs.target")
@@ -28,10 +42,12 @@
           machine.succeed("[ -e /sys/class ]") # /sys
           machine.succeed("[ -e /dev/null ]") # /dev
           machine.succeed("[ -e /proc/1 ]") # /proc
-          # stage-2-init mounted more special filesystems
-          machine.succeed("[ -e /dev/shm ]") # /dev/shm
           machine.succeed("[ -e /dev/pts/ptmx ]") # /dev/pts
-          machine.succeed("[ -e /run/keys ]") # /run/keys
+          t.assertIn("size=32768k", mount_options("/dev"))
+          t.assertIn("size=65536k", mount_options("/run"))
+          t.assertIn("size=16384k", mount_options("/dev/shm"))
+          t.assertIn("noexec", mount_options("/dev/shm"))
+          t.assertEqual("ramfs", machine.succeed("findmnt --noheadings --output FSTYPE --mountpoint /run/keys").strip())
           # /nixos-closure didn't leak into stage-2
           machine.succeed("[ ! -e /nixos-closure ]")
 
diff --git a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
index df9fc3681349..37548bdca9c2 100755
--- a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
+++ b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
@@ -58,11 +58,12 @@ if [[ ! -e $mountPoint/etc/NIXOS ]]; then
     exit 126
 fi
 
-mkdir -p "$mountPoint/dev" "$mountPoint/sys" "$mountPoint/proc"
-chmod 0755 "$mountPoint/dev" "$mountPoint/sys" "$mountPoint/proc"
+mkdir -p "$mountPoint/dev" "$mountPoint/sys" "$mountPoint/proc" "$mountPoint/run"
+chmod 0755 "$mountPoint/dev" "$mountPoint/sys" "$mountPoint/proc" "$mountPoint/run"
 mount --rbind /dev "$mountPoint/dev"
 mount --rbind /sys "$mountPoint/sys"
 mount --rbind /proc "$mountPoint/proc"
+mount -t tmpfs -o nosuid,nodev,mode=755 tmpfs "$mountPoint/run"
 
 # modified from https://github.com/archlinux/arch-install-scripts/blob/bb04ab435a5a89cd5e5ee821783477bc80db797f/arch-chroot.in#L26-L52
 chroot_add_resolv_conf() {
