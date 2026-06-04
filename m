From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] nixos-init: use rustix for mount syscalls instead of shelling out
Date: Thu, 04 Jun 2026 11:17:22 +0000
Message-ID: <527922.patch.2019c51eb20b@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922/commits/2019c51eb20b755b8a56ec6bcd5457701abcf587
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the dependency on a `mount` binary on PATH and avoids
process spawns during activation.
---
 pkgs/by-name/ni/nixos-init/Cargo.toml  |  2 +-
 pkgs/by-name/ni/nixos-init/src/fs.rs   | 34 +++++++++++++++++++++-
 pkgs/by-name/ni/nixos-init/src/init.rs | 39 ++++++++++----------------
 3 files changed, 49 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-init/Cargo.toml b/pkgs/by-name/ni/nixos-init/Cargo.toml
index 6bf08e16a327..cd6a69065715 100644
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
 xattr = "1.6.1"
diff --git a/pkgs/by-name/ni/nixos-init/src/fs.rs b/pkgs/by-name/ni/nixos-init/src/fs.rs
index 249cce1e2191..e727208a146a 100644
--- a/pkgs/by-name/ni/nixos-init/src/fs.rs
+++ b/pkgs/by-name/ni/nixos-init/src/fs.rs
@@ -1,6 +1,38 @@
-use std::{fs, path::Path};
+use std::{ffi::CString, fs, path::Path};
 
 use anyhow::{Context, Result, anyhow};
+use rustix::mount::MountFlags;
+
+/// Split mount options into VFS flags and a filesystem data string for `mount(2)`.
+///
+/// # Panics
+///
+/// Panics if any option contains an interior NUL byte.
+pub fn split_mount_opts<S: AsRef<str>>(opts: &[S]) -> (MountFlags, CString) {
+    let mut flags = MountFlags::empty();
+    let mut data = Vec::new();
+    for opt in opts {
+        match opt.as_ref() {
+            "ro" => flags |= MountFlags::RDONLY,
+            "rw" => flags.remove(MountFlags::RDONLY),
+            "nosuid" => flags |= MountFlags::NOSUID,
+            "nodev" => flags |= MountFlags::NODEV,
+            "noexec" => flags |= MountFlags::NOEXEC,
+            "sync" => flags |= MountFlags::SYNCHRONOUS,
+            "dirsync" => flags |= MountFlags::DIRSYNC,
+            "noatime" => flags |= MountFlags::NOATIME,
+            "nodiratime" => flags |= MountFlags::NODIRATIME,
+            "relatime" => flags |= MountFlags::RELATIME,
+            "strictatime" => flags |= MountFlags::STRICTATIME,
+            "lazytime" => flags |= MountFlags::LAZYTIME,
+            other => data.push(other),
+        }
+    }
+    (
+        flags,
+        CString::new(data.join(",")).expect("mount option contains NUL"),
+    )
+}
 
 /// Atomically symlink a file.
 ///
diff --git a/pkgs/by-name/ni/nixos-init/src/init.rs b/pkgs/by-name/ni/nixos-init/src/init.rs
index 44af1979f4b2..63d3ab8edfdb 100644
--- a/pkgs/by-name/ni/nixos-init/src/init.rs
+++ b/pkgs/by-name/ni/nixos-init/src/init.rs
@@ -1,8 +1,14 @@
-use std::{fs, os::unix::fs::PermissionsExt, path::Path, process::Command};
+use std::{fs, os::unix::fs::PermissionsExt, path::Path};
 
 use anyhow::{Context, Result};
+use rustix::mount::{MountFlags, mount_bind, mount_remount};
 
-use crate::{activate::activate, config::Config, fs::atomic_symlink, proc_mounts::Mounts};
+use crate::{
+    activate::activate,
+    config::Config,
+    fs::{atomic_symlink, split_mount_opts},
+    proc_mounts::Mounts,
+};
 
 const NIX_STORE_PATH: &str = "/nix/store";
 
@@ -77,29 +83,14 @@ fn remount_nix_store(prefix: &str, nix_store_mount_opts: &[String]) -> Result<()
     if !missing_opts.is_empty() {
         log::info!("Remounting /nix/store with {}...", missing_opts.join(","));
 
-        mount(&["--bind", &nix_store_path, &nix_store_path])?;
-        mount(&[
-            "-o",
-            &format!("remount,bind,{}", missing_opts.join(",")),
-            &nix_store_path,
-        ])?;
-    }
-
-    Ok(())
-}
+        mount_bind(&nix_store_path, &nix_store_path)
+            .with_context(|| format!("Failed to bind-mount {nix_store_path}"))?;
 
-/// Call `mount` with the provided `args`.
-fn mount(args: &[&str]) -> Result<()> {
-    let output = Command::new("mount")
-        .args(args)
-        .output()
-        .context("Failed to run mount. Most likely, the binary is not on PATH")?;
-
-    if !output.status.success() {
-        return Err(anyhow::anyhow!(
-            "mount executed unsuccessfully: {}",
-            String::from_utf8_lossy(&output.stdout)
-        ));
+        // MS_REMOUNT|MS_BIND sets the per-mount flags to exactly what is
+        // passed; any flag not included here is cleared.
+        let (flags, data) = split_mount_opts(nix_store_mount_opts);
+        mount_remount(&nix_store_path, MountFlags::BIND | flags, data.as_c_str())
+            .with_context(|| format!("Failed to remount {nix_store_path}"))?;
     }
 
     Ok(())
