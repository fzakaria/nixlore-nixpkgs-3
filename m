From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/etc-overlay: mount /etc via nixos-init
Date: Fri, 19 Jun 2026 16:22:30 +0000
Message-ID: <533343.patch.f70eb5b1f731@nixpkgs.nixlore.dev>
In-Reply-To: <533343@nixpkgs.nixlore.dev>
References: <533343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533343/commits/f70eb5b1f731f635a1a003881772c6c5c4eea45c
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the find-etc and clear-etc-opaque entrypoints with two new
ones that call into a shared setup_etc():
initrd-etc-overlay (discovers the layout from bootspec) and
mount-etc-overlay (takes it on the CLI for activation/nixos-enter).
The overlay and erofs metadata are built as detached mounts, with
file-backed erofs and fd-based lowerdir+ on recent kernels and
losetup / path-based lowerdir as fallbacks.
When /etc is already mounted, the new overlay is slid beneath it and
the old one is detached.

The upperdir reconciler now also removes whiteouts and copied-up
files that shadow nixos-managed entries, so deleting or replacing a
managed /etc entry at runtime no longer hides it permanently.

Fixes #505475
---
 .../modules/system/activation/nixos-init.nix  |   1 +
 nixos/modules/system/boot/systemd/initrd.nix  |   2 -
 nixos/modules/system/etc/etc-activation.nix   | 156 +----
 nixos/modules/system/etc/etc.nix              | 114 +---
 pkgs/by-name/ni/nixos-init/Cargo.lock         |   1 +
 pkgs/by-name/ni/nixos-init/Cargo.toml         |   3 +-
 pkgs/by-name/ni/nixos-init/README.md          |  16 +-
 pkgs/by-name/ni/nixos-init/package.nix        |   4 +-
 pkgs/by-name/ni/nixos-init/src/config.rs      |   2 +
 pkgs/by-name/ni/nixos-init/src/etc_overlay.rs | 573 +++++++++++++++---
 pkgs/by-name/ni/nixos-init/src/find_etc.rs    |  48 --
 pkgs/by-name/ni/nixos-init/src/lib.rs         |   4 +-
 pkgs/by-name/ni/nixos-init/src/main.rs        |   8 +-
 pkgs/by-name/ni/nixos-init/src/proc_mounts.rs |   6 +-
 14 files changed, 545 insertions(+), 393 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nixos-init/src/find_etc.rs

diff --git a/nixos/modules/system/activation/nixos-init.nix b/nixos/modules/system/activation/nixos-init.nix
index 2ca9949eceba..2e8f6a06dc36 100644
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
index 0ef8c6dabd39..5dade6887c7b 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -629,8 +629,6 @@ in
 
         # Resolving sysroot symlinks without code exec
         "${config.system.nixos-init.package}/bin/resolve-in-root"
-        # Find the etc paths
-        "${config.system.nixos-init.package}/bin/find-etc"
       ]
       ++ lib.optionals config.system.nixos-init.enable [
         "${config.system.nixos-init.package}/bin/initrd-init"
diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
index 0674cb2e9c0c..77e24545b24f 100644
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
@@ -46,133 +50,33 @@
       ];
 
       boot.initrd.systemd = {
-        storePaths = lib.mkIf config.system.etc.overlay.mutable [
-          "${config.system.nixos-init.package}/bin/clear-etc-opaque"
-        ];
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
-            ]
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
+        storePaths = [
+          "${config.system.nixos-init.package}/bin/initrd-etc-overlay"
+          # Only known at runtime whether file-backed erofs works.
+          "${initrdUtilLinux}/bin/losetup"
         ];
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
+            RequiresMountsFor = "/sysroot/nix/store";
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
index cfed543714ea..fb6c76bd4887 100644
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
diff --git a/pkgs/by-name/ni/nixos-init/Cargo.lock b/pkgs/by-name/ni/nixos-init/Cargo.lock
index e9d0c98cb115..f3d2fd1ddb09 100644
--- a/pkgs/by-name/ni/nixos-init/Cargo.lock
+++ b/pkgs/by-name/ni/nixos-init/Cargo.lock
@@ -139,6 +139,7 @@ dependencies = [
  "indoc",
  "log",
  "pathrs",
+ "rustix",
  "serde",
  "serde_json",
  "tempfile",
diff --git a/pkgs/by-name/ni/nixos-init/Cargo.toml b/pkgs/by-name/ni/nixos-init/Cargo.toml
index 6955ab5f091b..f6ef4e591148 100644
--- a/pkgs/by-name/ni/nixos-init/Cargo.toml
+++ b/pkgs/by-name/ni/nixos-init/Cargo.toml
@@ -8,13 +8,14 @@ anyhow = "1.0.98"
 log = "0.4.27"
 env_logger = { version = "0.11.8", default-features = false }
 pathrs = "0.2.2"
+rustix = { version = "1.1.3", features = ["fs", "mount"] }
 serde = { version = "1.0.228", features = ["derive"] }
 serde_json = "1.0.145"
 bootspec = "2.0.0"
+tempfile = "3.20.0"
 xattr = "1.6.1"
 
 [dev-dependencies]
-tempfile = "3.20.0"
 indoc = "2.0.6"
 
 [profile.release]
diff --git a/pkgs/by-name/ni/nixos-init/README.md b/pkgs/by-name/ni/nixos-init/README.md
index 96b50f3449ce..4b7b9a30410a 100644
--- a/pkgs/by-name/ni/nixos-init/README.md
+++ b/pkgs/by-name/ni/nixos-init/README.md
@@ -49,12 +49,16 @@ closure. Currently nixos-init comes in at ~500 KiB.
 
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
+  Both entrypoints reconcile the mutable upperdir against the new metadata
+  layer (clearing stale opaque markers and removing whiteouts and copied-up
+  files that shadow managed entries), so the lowerdir always wins for paths
+  managed by `environment.etc`.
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
index a5c681ff0869..917bfdb9cb72 100644
--- a/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs
+++ b/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs
@@ -1,126 +1,491 @@
 use std::{
     env, fs,
+    os::{
+        fd::{AsFd, AsRawFd, BorrowedFd, OwnedFd},
+        unix::fs::FileTypeExt,
+    },
     path::{Path, PathBuf},
 };
 
 use anyhow::{Context, Result, bail};
+use rustix::{
+    fs::{CWD, Mode, OFlags, mkdirat, openat},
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
+
+const OVERLAY_XATTR_PREFIX: &str = "trusted.overlay.";
+const METADATA_MOUNT_PREFIX: &str = "/run/nixos-etc-metadata";
+
+pub struct EtcLayout {
+    pub etc: String,
+    pub metadata_image: String,
+    pub basedir: String,
+    pub rw: Option<RwLayout>,
+}
+
+/// Mutable overlay state directory containing `upper/` and `work/`.
+pub struct RwLayout {
+    pub base: PathBuf,
+}
 
-const OVERLAY_OPAQUE_XATTR: &str = "trusted.overlay.opaque";
+impl RwLayout {
+    fn upper(&self) -> PathBuf {
+        self.base.join("upper")
+    }
+
+    fn work(&self) -> PathBuf {
+        self.base.join("work")
+    }
+}
 
-/// Entrypoint for the `clear-etc-opaque` binary.
+/// Entrypoint for the `mount-etc-overlay` binary.
 ///
-/// When a directory is created in the mutable `/etc` overlay that does not yet
-/// exist in the lowerdir, overlayfs marks it opaque in the upperdir. This is
-/// correct at creation time, but becomes stale when a later generation adds
-/// entries under that same directory to the metadata layer: the opaque marker
-/// hides them.
+/// The activation script cannot reference its own toplevel, so it passes
+/// the layout on the command line.
+pub fn mount_etc_overlay() -> Result<()> {
+    let args: Vec<String> = env::args().collect();
+
+    let layout = match args.len() {
+        3 => EtcLayout {
+            etc: "/etc".to_string(),
+            metadata_image: args[1].clone(),
+            basedir: args[2].clone(),
+            rw: None,
+        },
+        4 => EtcLayout {
+            etc: "/etc".to_string(),
+            metadata_image: args[1].clone(),
+            basedir: args[2].clone(),
+            rw: Some(RwLayout {
+                base: PathBuf::from(&args[3]),
+            }),
+        },
+        _ => bail!("Usage: {} <metadata-image> <basedir> [<rw-state>]", args[0]),
+    };
+
+    setup_etc(&layout)
+}
+
+/// Entrypoint for the `initrd-etc-overlay` binary.
 ///
-/// This walks the (newly mounted) metadata layer and removes
-/// `trusted.overlay.opaque` from any upperdir directory that now has a
-/// directory counterpart in the lowerdir, turning it back into a merged view.
-/// Files the user placed in the upperdir remain visible (upperdir wins
-/// per-entry) and individual whiteouts are preserved; only the blanket hiding
-/// of lowerdir content is undone.
+/// The layout comes from `init=` and bootspec so the initrd does not need
+/// to be rebuilt per generation.
+pub fn initrd_etc_overlay() -> Result<()> {
+    let init_in_sysroot =
+        find_init_in_prefix(SYSROOT_PATH).context("Failed to find init in sysroot")?;
+
+    // A non-NixOS init= (e.g. init=/bin/sh) has no etc metadata image. Skip
+    // mounting the overlay so initrd-init can switch root to the init directly.
+    let Ok(toplevel) = verify_init_is_nixos(SYSROOT_PATH, &init_in_sysroot) else {
+        log::info!(
+            "{} is not a NixOS system - not setting up the etc overlay.",
+            init_in_sysroot.display()
+        );
+        return Ok(());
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
+            base: Path::new(SYSROOT_PATH).join(".rw-etc"),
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
+/// Mount or atomically remount the `/etc` overlay.
+pub fn setup_etc(layout: &EtcLayout) -> Result<()> {
+    log::info!("Setting up {} overlay...", layout.etc);
+
+    if let Some(rw) = &layout.rw {
+        for d in [rw.upper(), rw.work()] {
+            fs::create_dir_all(&d).with_context(|| format!("Failed to create {}", d.display()))?;
+        }
+    }
+
+    let meta = build_metadata(&layout.metadata_image)?;
+
+    if let Some(rw) = &layout.rw {
+        let meta_path = PathBuf::from(format!("/proc/self/fd/{}", meta.as_raw_fd()));
+        reconcile_upperdir(&meta_path, &rw.upper())?;
+    }
+
+    let ovl = build_overlay(meta.as_fd(), layout)?;
+    drop(meta);
+
+    let mounts = Mounts::parse_from_proc_mounts()?;
+    if mounts.find_mountpoint(&layout.etc).is_none() {
+        // No previous /etc (initrd, nixos-enter): attach directly.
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
+    } else {
+        transfer_submounts(&mounts, &layout.etc, ovl.as_fd(), layout.rw.is_some())?;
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
+    }
+
+    cleanup_legacy_metadata_mounts(&mounts);
+
+    Ok(())
+}
+
+/// Build the erofs metadata image as a detached mount fd.
 ///
-/// See <https://github.com/NixOS/nixpkgs/issues/505475>.
+/// Tries file-backed erofs first, falling back to a loop device.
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
+/// Build the `/etc` overlay as a detached mount fd.
 ///
-/// Usage: `clear-etc-opaque <metadata-mount> <upperdir>`
-pub fn clear_etc_opaque() -> Result<()> {
-    let args: Vec<String> = env::args().collect();
+/// Passes the metadata layer by fd on modern kernels. On older kernels
+/// we attach it under `/run` and use the legacy `lowerdir` string.
+fn build_overlay(meta: BorrowedFd<'_>, layout: &EtcLayout) -> Result<OwnedFd> {
+    let fs = fsopen("overlay", FsOpenFlags::FSOPEN_CLOEXEC).context("fsopen overlay")?;
 
-    if args.len() != 3 {
-        bail!("Usage: {} <metadata-mount> <upperdir>", args[0]);
+    match fsconfig_set_fd(fs.as_fd(), "lowerdir+", meta) {
+        Ok(()) => {
+            fsconfig_set_string(fs.as_fd(), "datadir+", &layout.basedir)
+                .context("fsconfig datadir+")?;
+        }
+        Err(Errno::INVAL) => {
+            log::info!("fd-based overlay layers not available, attaching metadata under /run.");
+            let p = make_temp_dir(&format!("{METADATA_MOUNT_PREFIX}."))?;
+            move_mount(meta, "", CWD, &p, MoveMountFlags::MOVE_MOUNT_F_EMPTY_PATH)
+                .context("Failed to attach metadata under /run")?;
+            fsconfig_set_string(
+                fs.as_fd(),
+                "lowerdir",
+                format!("{}::{}", p.display(), layout.basedir),
+            )
+            .context("fsconfig lowerdir")?;
+        }
+        Err(e) => return Err(e).context("fsconfig lowerdir+"),
     }
 
-    let metadata_mount = PathBuf::from(&args[1]);
-    let upperdir = PathBuf::from(&args[2]);
+    fsconfig_set_string(fs.as_fd(), "redirect_dir", "on").context("fsconfig redirect_dir")?;
+    fsconfig_set_string(fs.as_fd(), "metacopy", "on").context("fsconfig metacopy")?;
+    if let Some(rw) = &layout.rw {
+        fsconfig_set_string(fs.as_fd(), "upperdir", rw.upper()).context("fsconfig upperdir")?;
+        fsconfig_set_string(fs.as_fd(), "workdir", rw.work()).context("fsconfig workdir")?;
+    }
+    fsconfig_create(fs.as_fd()).context("fsconfig create overlay")?;
 
-    if !upperdir.is_dir() {
-        // Nothing to clear (e.g. first boot before the upperdir is created).
-        log::info!(
-            "Upperdir {} does not exist, nothing to clear.",
-            upperdir.display()
+    let mut attrs = MountAttrFlags::MOUNT_ATTR_NODEV
+        | MountAttrFlags::MOUNT_ATTR_NOSUID
+        | MountAttrFlags::MOUNT_ATTR_RELATIME;
+    if layout.rw.is_none() {
+        attrs |= MountAttrFlags::MOUNT_ATTR_RDONLY;
+    }
+    fsmount(fs.as_fd(), FsMountFlags::FSMOUNT_CLOEXEC, attrs).context("fsmount overlay")
+}
+
+/// Bind the submounts of the old `/etc` into the new overlay.
+fn transfer_submounts(
+    mounts: &Mounts,
+    etc: &str,
+    ovl: BorrowedFd<'_>,
+    mutable: bool,
+) -> Result<()> {
+    let prefix = format!("{etc}/");
+    for m in mounts.iter() {
+        let Some(rel) = m.file.strip_prefix(&prefix) else {
+            continue;
+        };
+        let Some(target) = resolve_mountpoint(ovl, rel, &m.file, mutable)? else {
+            log::warn!(
+                "Dropping submount {}: mountpoint to mount on does not exist in the new read-only /etc image.",
+                m.file
+            );
+            continue;
+        };
+        // Non-recursive: nested submounts are iterated separately.
+        let src = open_tree(CWD, &m.file, OpenTreeFlags::OPEN_TREE_CLONE)
+            .with_context(|| format!("Failed to clone submount {}", m.file))?;
+        move_mount(
+            src.as_fd(),
+            "",
+            target.as_fd(),
+            "",
+            MoveMountFlags::MOVE_MOUNT_F_EMPTY_PATH | MoveMountFlags::MOVE_MOUNT_T_EMPTY_PATH,
+        )
+        .with_context(|| format!("Failed to attach submount {rel} into new /etc"))?;
+    }
+    Ok(())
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
+        }
+        let mut flags = OFlags::PATH | OFlags::NOFOLLOW;
+        if want_dir {
+            flags |= OFlags::DIRECTORY;
+        }
+        cur = match openat(cur.as_fd(), comp, flags, Mode::empty()) {
+            Ok(fd) => fd,
+            Err(Errno::NOENT) if !create => return Ok(None),
+            Err(e) => {
+                return Err(e).with_context(|| format!("Failed to open {comp} in new /etc"));
+            }
+        };
+    }
+    Ok(Some(cur))
+}
+
+fn cleanup_legacy_metadata_mounts(mounts: &Mounts) {
+    for m in mounts.iter() {
+        if !m.file.starts_with(METADATA_MOUNT_PREFIX) {
+            continue;
+        }
+        if let Err(e) = unmount(&m.file, UnmountFlags::DETACH) {
+            log::warn!("Failed to unmount stale {}: {e}.", m.file);
+            continue;
+        }
+        let _ = fs::remove_dir(&m.file);
+    }
+}
+
+fn make_temp_dir(prefix: &str) -> Result<PathBuf> {
+    let (dir, name) = prefix
+        .rsplit_once('/')
+        .context("temp dir prefix must contain a directory")?;
+    Ok(tempfile::Builder::new()
+        .prefix(name)
+        .tempdir_in(dir)
+        .with_context(|| format!("Failed to create temp dir under {dir}"))?
+        .keep())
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
         );
-        return Ok(());
     }
+    let path = String::from_utf8(out.stdout)?.trim().to_string();
 
-    clear_opaque_markers(&metadata_mount, &metadata_mount, &upperdir)
+    // Detaching a busy loop device only sets autoclear, so it goes away with
+    // the erofs mount. The guard keeps it busy until then.
+    let guard =
+        fs::File::open(&path).with_context(|| format!("Failed to open loop device {path}"))?;
+    let _ = std::process::Command::new("losetup")
+        .args(["--detach", &path])
+        .status();
+
+    Ok((path, guard))
+}
+
+/// Remove upperdir entries that shadow managed lowerdir entries.
+///
+/// Overlayfs assumes the lowerdir never changes for a given upperdir, but
+/// we swap it on every switch. See <https://github.com/NixOS/nixpkgs/issues/505475>.
+fn reconcile_upperdir(metadata_root: &Path, upperdir: &Path) -> Result<()> {
+    reconcile_dir(metadata_root, upperdir)
 }
 
-/// Recursively walk `current` (a subtree of `metadata_root`) and clear the
-/// opaque xattr from the corresponding directory in `upperdir`.
-fn clear_opaque_markers(metadata_root: &Path, current: &Path, upperdir: &Path) -> Result<()> {
-    let entries = fs::read_dir(current)
-        .with_context(|| format!("Failed to read directory {}", current.display()))?;
+fn reconcile_dir(metadata_dir: &Path, upper_dir: &Path) -> Result<()> {
+    let entries = fs::read_dir(metadata_dir)
+        .with_context(|| format!("Failed to read directory {}", metadata_dir.display()))?;
 
     for entry in entries {
         let entry =
-            entry.with_context(|| format!("Failed to read entry in {}", current.display()))?;
+            entry.with_context(|| format!("Failed to read entry in {}", metadata_dir.display()))?;
+        let target = upper_dir.join(entry.file_name());
 
-        // Use the entry's own type info (no symlink following) so we only
-        // recurse into real directories of the metadata image.
-        if !entry
+        let meta_is_dir = entry
             .file_type()
             .with_context(|| format!("Failed to stat {}", entry.path().display()))?
-            .is_dir()
-        {
+            .is_dir();
+        let Ok(upper_meta) = fs::symlink_metadata(&target) else {
             continue;
-        }
+        };
 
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
+        if meta_is_dir && upper_meta.is_dir() {
+            clear_overlay_xattrs(&target);
+            reconcile_dir(&entry.path(), &target)?;
+        } else {
+            remove_upper_entry(&target, &upper_meta);
         }
     }
 
     Ok(())
 }
 
-/// Remove the `trusted.overlay.opaque` xattr from `path` if present.
-fn remove_opaque_xattr(path: &Path) {
-    // Check first instead of removing unconditionally: lremovexattr(2) reports
-    // a missing attribute as ENODATA, which std does not map to a stable
-    // io::ErrorKind, so distinguishing it from real errors is awkward.
-    match xattr::get(path, OVERLAY_OPAQUE_XATTR) {
-        Ok(None) => return,
-        Ok(Some(_)) => {}
+fn remove_upper_entry(path: &Path, meta: &fs::Metadata) {
+    let ft = meta.file_type();
+    let kind = if ft.is_char_device() {
+        "whiteout"
+    } else if ft.is_symlink() {
+        "symlink"
+    } else if ft.is_dir() {
+        "directory"
+    } else {
+        "file"
+    };
+
+    let res = if ft.is_dir() {
+        fs::remove_dir_all(path)
+    } else {
+        fs::remove_file(path)
+    };
+
+    match res {
+        Ok(()) => {
+            log::info!(
+                "Removed upperdir {kind} {} shadowing managed /etc entry.",
+                path.display()
+            );
+        }
         Err(err) => {
+            // Not fatal, at worst the entry stays hidden.
             log::warn!(
-                "Failed to read {OVERLAY_OPAQUE_XATTR} on {}: {err}.",
+                "Failed to remove upperdir {kind} {}: {err}.",
                 path.display()
             );
-            return;
         }
     }
+}
 
-    match xattr::remove(path, OVERLAY_OPAQUE_XATTR) {
-        Ok(()) => {
-            log::info!("Cleared stale opaque marker from {}.", path.display());
-        }
+/// Strip `trusted.overlay.*` xattrs from an upperdir directory.
+///
+/// opaque, redirect and origin all reference the old lowerdir.
+fn clear_overlay_xattrs(path: &Path) {
+    let names = match xattr::list(path) {
+        Ok(names) => names,
         Err(err) => {
-            // Don't abort the boot over this; the worst case is that some
-            // declaratively-managed /etc entries stay hidden, which is what
-            // would happen anyway without this fixup.
-            log::warn!(
-                "Failed to remove {OVERLAY_OPAQUE_XATTR} from {}: {err}.",
+            log::warn!("Failed to list xattrs on {}: {err}.", path.display());
+            return;
+        }
+    };
+    for name in names {
+        if !name
+            .as_encoded_bytes()
+            .starts_with(OVERLAY_XATTR_PREFIX.as_bytes())
+        {
+            continue;
+        }
+        match xattr::remove(path, &name) {
+            Ok(()) => log::info!(
+                "Cleared stale {} from {}.",
+                name.to_string_lossy(),
                 path.display()
-            );
+            ),
+            Err(err) => log::warn!(
+                "Failed to remove {} from {}: {err}.",
+                name.to_string_lossy(),
+                path.display()
+            ),
         }
     }
 }
@@ -129,10 +494,36 @@ fn remove_opaque_xattr(path: &Path) {
 mod tests {
     use super::*;
 
+    use std::os::unix::fs::symlink;
+
     use tempfile::tempdir;
 
     #[test]
-    fn clears_opaque_only_for_matching_dirs() -> Result<()> {
+    fn removes_shadows_and_preserves_unmanaged() -> Result<()> {
+        let metadata = tempdir()?;
+        let upper = tempdir()?;
+
+        fs::create_dir_all(metadata.path().join("sub"))?;
+        symlink("/nix/store/x", metadata.path().join("sub/managed"))?;
+        symlink("/nix/store/y", metadata.path().join("sub/replaced"))?;
+
+        // Whiteouts need mknod, so that case is covered by the VM test.
+        fs::create_dir_all(upper.path().join("sub"))?;
+        fs::write(upper.path().join("sub/replaced"), b"mine")?;
+        fs::write(upper.path().join("sub/user-file"), b"keep")?;
+        fs::write(upper.path().join("only-upper"), b"keep")?;
+
+        reconcile_upperdir(metadata.path(), upper.path())?;
+
+        assert!(!upper.path().join("sub/replaced").exists());
+        assert_eq!(fs::read(upper.path().join("sub/user-file"))?, b"keep");
+        assert_eq!(fs::read(upper.path().join("only-upper"))?, b"keep");
+
+        Ok(())
+    }
+
+    #[test]
+    fn clears_overlay_xattrs_only_for_matching_dirs() -> Result<()> {
         if !xattr::SUPPORTED_PLATFORM {
             return Ok(());
         }
@@ -140,28 +531,26 @@ mod tests {
         let metadata = tempdir()?;
         let upper = tempdir()?;
 
-        // lowerdir gained nixos/sub in the new generation.
         fs::create_dir_all(metadata.path().join("nixos/sub"))?;
-        // upperdir has an opaque nixos/ from before.
         fs::create_dir_all(upper.path().join("nixos"))?;
-        // upperdir directory without a lowerdir counterpart: we only clear
-        // markers where the lowerdir has a matching directory, so this one
-        // must stay opaque.
         fs::create_dir_all(upper.path().join("only-upper"))?;
 
-        // The build sandbox usually lacks CAP_SYS_ADMIN, so trusted.* xattrs
-        // cannot be set. Skip in that case rather than fail the build.
-        if xattr::set(upper.path().join("nixos"), OVERLAY_OPAQUE_XATTR, b"y").is_err() {
+        let opaque = "trusted.overlay.opaque";
+        let redirect = "trusted.overlay.redirect";
+        // trusted.* xattrs need CAP_SYS_ADMIN, which the build sandbox lacks.
+        if xattr::set(upper.path().join("nixos"), opaque, b"y").is_err() {
             eprintln!("skipping: cannot set trusted.* xattrs in this environment");
             return Ok(());
         }
-        xattr::set(upper.path().join("only-upper"), OVERLAY_OPAQUE_XATTR, b"y")?;
+        xattr::set(upper.path().join("nixos"), redirect, b"/elsewhere")?;
+        xattr::set(upper.path().join("only-upper"), opaque, b"y")?;
 
-        clear_opaque_markers(metadata.path(), metadata.path(), upper.path())?;
+        reconcile_upperdir(metadata.path(), upper.path())?;
 
-        assert!(xattr::get(upper.path().join("nixos"), OVERLAY_OPAQUE_XATTR)?.is_none());
+        assert!(xattr::get(upper.path().join("nixos"), opaque)?.is_none());
+        assert!(xattr::get(upper.path().join("nixos"), redirect)?.is_none());
         assert_eq!(
-            xattr::get(upper.path().join("only-upper"), OVERLAY_OPAQUE_XATTR)?.as_deref(),
+            xattr::get(upper.path().join("only-upper"), opaque)?.as_deref(),
             Some(b"y".as_slice())
         );
 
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
index bef10017f1ea..54d20cd2ec6a 100644
--- a/pkgs/by-name/ni/nixos-init/src/main.rs
+++ b/pkgs/by-name/ni/nixos-init/src/main.rs
@@ -2,7 +2,9 @@ use std::{env, io::Write, process::ExitCode};
 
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
index 3ab2d505144d..27a0a9b54291 100644
--- a/pkgs/by-name/ni/nixos-init/src/proc_mounts.rs
+++ b/pkgs/by-name/ni/nixos-init/src/proc_mounts.rs
@@ -9,7 +9,7 @@ pub struct Mounts {
 #[derive(Debug)]
 pub struct Mount {
     _spec: String,
-    file: String,
+    pub file: String,
     _vfstype: String,
     pub mntopts: MntOpts,
 }
@@ -44,6 +44,10 @@ impl Mounts {
     pub fn find_mountpoint(&self, mountpoint: &str) -> Option<&Mount> {
         self.inner.iter().rev().find(|m| m.file == mountpoint)
     }
+
+    pub fn iter(&self) -> impl Iterator<Item = &Mount> {
+        self.inner.iter()
+    }
 }
 
 impl MntOpts {
