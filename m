From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos-init: snapshot the /etc upperdir on live switch
Date: Fri, 19 Jun 2026 16:22:32 +0000
Message-ID: <533343.patch.5c00179ee138@nixpkgs.nixlore.dev>
In-Reply-To: <533343@nixpkgs.nixlore.dev>
References: <533343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533343/commits/5c00179ee138f8b23e3e5ce52c450d67f3e3bc82
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reconciling the upperdir of the live /etc overlay during switch is
undefined behaviour since we mess with the state of a live overlayfs.
We already get a kernel warning in the logs because of the shared upperdir
between the two overlayfs mounts.
It also risks losing user replacements of managed files if activation
crashes before the new mount is revealed.

Instead, take a hardlink-tree snapshot at /.rw-etc/upper.next,
reconcile and mount against that, and promote it with RENAME_EXCHANGE
after the new overlay is in place. A crash at any point leaves the
canonical /.rw-etc/upper untouched. The initrd path keeps reconciling
in place since nothing has the upperdir mounted there.
---
 .../tests/activation/etc-overlay-mutable.nix  |  10 ++
 pkgs/by-name/ni/nixos-init/src/etc_overlay.rs | 156 ++++++++++++++----
 2 files changed, 134 insertions(+), 32 deletions(-)

diff --git a/nixos/tests/activation/etc-overlay-mutable.nix b/nixos/tests/activation/etc-overlay-mutable.nix
index d64a33d3e8df..b4072ff8f36f 100644
--- a/nixos/tests/activation/etc-overlay-mutable.nix
+++ b/nixos/tests/activation/etc-overlay-mutable.nix
@@ -124,6 +124,10 @@
         # #507963: whiteout must be removed on switch.
         machine.succeed("rm /etc/managed-subdir/managed-link")
         machine.succeed("test -c /.rw-etc/upper/managed-subdir/managed-link")
+        # The reconciler must operate on a snapshot, not the live upperdir.
+        machine.succeed("rm /etc/managed-subdir/replaced-link")
+        machine.succeed("echo -n live > /etc/managed-subdir/replaced-link")
+        upper_ino = machine.succeed("stat -c %i /.rw-etc/upper").strip()
 
         # Directory submount, target only in upperdir.
         machine.succeed("mkdir /etc/mountpoint")
@@ -152,6 +156,12 @@
         assert machine.succeed("cat /etc/mutable") == "mutable"
         machine.succeed("test -L /etc/managed-subdir/managed-link")
         machine.fail("test -e /.rw-etc/upper/managed-subdir/managed-link")
+        machine.succeed("test -L /etc/managed-subdir/replaced-link")
+
+        # /.rw-etc/upper was promoted from the snapshot, not edited in place.
+        assert machine.succeed("stat -c %i /.rw-etc/upper").strip() != upper_ino
+        machine.fail("test -e /.rw-etc.next")
+        machine.fail("dmesg | grep -F 'overlayfs: upperdir is in-use'")
 
         # #505475: opaque marker must be cleared on switch.
         print(machine.succeed("ls -la /etc/nixos/"))
diff --git a/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs b/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs
index 917bfdb9cb72..c36ec9fe8019 100644
--- a/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs
+++ b/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs
@@ -2,14 +2,14 @@ use std::{
     env, fs,
     os::{
         fd::{AsFd, AsRawFd, BorrowedFd, OwnedFd},
-        unix::fs::FileTypeExt,
+        unix::fs::{FileTypeExt, MetadataExt, PermissionsExt, chown},
     },
     path::{Path, PathBuf},
 };
 
 use anyhow::{Context, Result, bail};
 use rustix::{
-    fs::{CWD, Mode, OFlags, mkdirat, openat},
+    fs::{CWD, Mode, OFlags, RenameFlags, mkdirat, openat, renameat_with},
     io::Errno,
     mount::{
         FsMountFlags, FsOpenFlags, MountAttrFlags, MoveMountFlags, OpenTreeFlags, UnmountFlags,
@@ -33,7 +33,7 @@ pub struct EtcLayout {
     pub rw: Option<RwLayout>,
 }
 
-/// Mutable overlay state directory containing `upper/` and `work/`.
+#[derive(Clone)]
 pub struct RwLayout {
     pub base: PathBuf,
 }
@@ -46,6 +46,17 @@ impl RwLayout {
     fn work(&self) -> PathBuf {
         self.base.join("work")
     }
+
+    /// Sibling `.next` state dir, used while the live `/etc` still has the canonical one mounted.
+    fn next(&self) -> RwLayout {
+        let mut base = self.base.clone().into_os_string();
+        base.push(".next");
+        RwLayout { base: base.into() }
+    }
+
+    fn remove(&self) -> std::io::Result<()> {
+        fs::remove_dir_all(&self.base)
+    }
 }
 
 /// Entrypoint for the `mount-etc-overlay` binary.
@@ -132,36 +143,43 @@ fn in_sysroot(path: &str) -> Result<String> {
 pub fn setup_etc(layout: &EtcLayout) -> Result<()> {
     log::info!("Setting up {} overlay...", layout.etc);
 
+    let mounts = Mounts::parse_from_proc_mounts()?;
+    let live = mounts.find_mountpoint(&layout.etc).is_some();
+
     if let Some(rw) = &layout.rw {
         for d in [rw.upper(), rw.work()] {
             fs::create_dir_all(&d).with_context(|| format!("Failed to create {}", d.display()))?;
         }
+        // Left behind by a crashed switch.
+        let next = rw.next();
+        if let Err(e) = next.remove()
+            && e.kind() != std::io::ErrorKind::NotFound
+        {
+            log::warn!("Failed to remove stale {}: {e}.", next.base.display());
+        }
     }
 
     let meta = build_metadata(&layout.metadata_image)?;
+    let meta_path = PathBuf::from(format!("/proc/self/fd/{}", meta.as_raw_fd()));
+
+    let mount_rw = match &layout.rw {
+        // The live overlay still has the upperdir open.
+        Some(rw) if live => {
+            let next = snapshot_upperdir(rw)?;
+            reconcile_upperdir(&meta_path, &next.upper())?;
+            Some(next)
+        }
+        Some(rw) => {
+            reconcile_upperdir(&meta_path, &rw.upper())?;
+            Some(rw.clone())
+        }
+        None => None,
+    };
 
-    if let Some(rw) = &layout.rw {
-        let meta_path = PathBuf::from(format!("/proc/self/fd/{}", meta.as_raw_fd()));
-        reconcile_upperdir(&meta_path, &rw.upper())?;
-    }
-
-    let ovl = build_overlay(meta.as_fd(), layout)?;
+    let ovl = build_overlay(meta.as_fd(), layout, mount_rw.as_ref())?;
     drop(meta);
 
-    let mounts = Mounts::parse_from_proc_mounts()?;
-    if mounts.find_mountpoint(&layout.etc).is_none() {
-        // No previous /etc (initrd, nixos-enter): attach directly.
-        fs::create_dir_all(&layout.etc)
-            .with_context(|| format!("Failed to create {}", layout.etc))?;
-        move_mount(
-            ovl.as_fd(),
-            "",
-            CWD,
-            &layout.etc,
-            MoveMountFlags::MOVE_MOUNT_F_EMPTY_PATH,
-        )
-        .with_context(|| format!("Failed to attach overlay at {}", layout.etc))?;
-    } else {
+    if live {
         transfer_submounts(&mounts, &layout.etc, ovl.as_fd(), layout.rw.is_some())?;
 
         let etc_fd = open_tree(CWD, &layout.etc, OpenTreeFlags::empty())
@@ -179,6 +197,21 @@ pub fn setup_etc(layout: &EtcLayout) -> Result<()> {
 
         unmount(&layout.etc, UnmountFlags::DETACH)
             .with_context(|| format!("Failed to detach old {}", layout.etc))?;
+
+        if let Some(rw) = &layout.rw {
+            commit_upperdir(rw)?;
+        }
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
     }
 
     cleanup_legacy_metadata_mounts(&mounts);
@@ -186,9 +219,67 @@ pub fn setup_etc(layout: &EtcLayout) -> Result<()> {
     Ok(())
 }
 
-/// Build the erofs metadata image as a detached mount fd.
+/// Hardlink-copy the upperdir into a fresh `.next` state dir.
+fn snapshot_upperdir(rw: &RwLayout) -> Result<RwLayout> {
+    let next = rw.next();
+    fs::create_dir(&next.base)
+        .with_context(|| format!("Failed to create {}", next.base.display()))?;
+    link_tree(&rw.upper(), &next.upper())
+        .with_context(|| format!("Failed to snapshot {}", rw.upper().display()))?;
+    fs::create_dir(next.work())
+        .with_context(|| format!("Failed to create {}", next.work().display()))?;
+    Ok(next)
+}
+
+/// Recreate the tree at `src` under `dst` with hardlinks.
 ///
-/// Tries file-backed erofs first, falling back to a loop device.
+/// File inodes are shared, so only directory xattrs need to be copied.
+fn link_tree(src: &Path, dst: &Path) -> Result<()> {
+    let meta = fs::symlink_metadata(src)?;
+    fs::create_dir(dst)?;
+    fs::set_permissions(dst, fs::Permissions::from_mode(meta.mode() & 0o7777))?;
+    chown(dst, Some(meta.uid()), Some(meta.gid()))?;
+    for name in xattr::list(src)? {
+        if let Some(val) = xattr::get(src, &name)? {
+            xattr::set(dst, &name, &val)?;
+        }
+    }
+
+    for entry in fs::read_dir(src)? {
+        let entry = entry?;
+        let d = dst.join(entry.file_name());
+        if entry.file_type()?.is_dir() {
+            link_tree(&entry.path(), &d)?;
+        } else {
+            fs::hard_link(entry.path(), &d)?;
+        }
+    }
+    Ok(())
+}
+
+/// Atomically swap the state dir with its `.next` sibling.
+///
+/// Both overlays hold their upper/work dirs by dentry, so renaming an
+/// ancestor is transparent to them.
+fn commit_upperdir(rw: &RwLayout) -> Result<()> {
+    let next = rw.next();
+    renameat_with(CWD, &rw.base, CWD, &next.base, RenameFlags::EXCHANGE).with_context(|| {
+        format!(
+            "Failed to exchange {} and {}",
+            rw.base.display(),
+            next.base.display()
+        )
+    })?;
+    if let Err(e) = next.remove() {
+        log::warn!(
+            "Failed to remove old state dir which was moved to {}: {e}.",
+            next.base.display()
+        );
+    }
+    Ok(())
+}
+
+/// Mount the erofs metadata image as a detached mount.
 fn build_metadata(image: &str) -> Result<OwnedFd> {
     let attrs = MountAttrFlags::MOUNT_ATTR_RDONLY
         | MountAttrFlags::MOUNT_ATTR_NODEV
@@ -215,11 +306,12 @@ fn build_erofs(source: &str, attrs: MountAttrFlags) -> rustix::io::Result<OwnedF
     fsmount(fs.as_fd(), FsMountFlags::FSMOUNT_CLOEXEC, attrs)
 }
 
-/// Build the `/etc` overlay as a detached mount fd.
-///
-/// Passes the metadata layer by fd on modern kernels. On older kernels
-/// we attach it under `/run` and use the legacy `lowerdir` string.
-fn build_overlay(meta: BorrowedFd<'_>, layout: &EtcLayout) -> Result<OwnedFd> {
+/// Build the `/etc` overlay as a detached mount.
+fn build_overlay(
+    meta: BorrowedFd<'_>,
+    layout: &EtcLayout,
+    rw: Option<&RwLayout>,
+) -> Result<OwnedFd> {
     let fs = fsopen("overlay", FsOpenFlags::FSOPEN_CLOEXEC).context("fsopen overlay")?;
 
     match fsconfig_set_fd(fs.as_fd(), "lowerdir+", meta) {
@@ -244,7 +336,7 @@ fn build_overlay(meta: BorrowedFd<'_>, layout: &EtcLayout) -> Result<OwnedFd> {
 
     fsconfig_set_string(fs.as_fd(), "redirect_dir", "on").context("fsconfig redirect_dir")?;
     fsconfig_set_string(fs.as_fd(), "metacopy", "on").context("fsconfig metacopy")?;
-    if let Some(rw) = &layout.rw {
+    if let Some(rw) = rw {
         fsconfig_set_string(fs.as_fd(), "upperdir", rw.upper()).context("fsconfig upperdir")?;
         fsconfig_set_string(fs.as_fd(), "workdir", rw.work()).context("fsconfig workdir")?;
     }
@@ -253,7 +345,7 @@ fn build_overlay(meta: BorrowedFd<'_>, layout: &EtcLayout) -> Result<OwnedFd> {
     let mut attrs = MountAttrFlags::MOUNT_ATTR_NODEV
         | MountAttrFlags::MOUNT_ATTR_NOSUID
         | MountAttrFlags::MOUNT_ATTR_RELATIME;
-    if layout.rw.is_none() {
+    if rw.is_none() {
         attrs |= MountAttrFlags::MOUNT_ATTR_RDONLY;
     }
     fsmount(fs.as_fd(), FsMountFlags::FSMOUNT_CLOEXEC, attrs).context("fsmount overlay")
