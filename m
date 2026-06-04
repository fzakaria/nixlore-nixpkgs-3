From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos-init: use rustix for mount syscalls instead of shelling out
Date: Thu, 04 Jun 2026 11:17:20 +0000
Message-ID: <527922.patch.1dcdf7e86fa3@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922/commits/1dcdf7e86fa3547d2d26564eeb1ff3c23a50e2c0
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the dependency on a `mount` binary on PATH.
---
 pkgs/by-name/ni/nixos-init/Cargo.toml  |  2 +-
 pkgs/by-name/ni/nixos-init/src/fs.rs   | 54 ++++++++++++++++++++++++++
 pkgs/by-name/ni/nixos-init/src/init.rs | 45 ++++++++++-----------
 3 files changed, 76 insertions(+), 25 deletions(-)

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
index 249cce1e2191..bc1503cf9fb1 100644
--- a/pkgs/by-name/ni/nixos-init/src/fs.rs
+++ b/pkgs/by-name/ni/nixos-init/src/fs.rs
@@ -1,6 +1,35 @@
 use std::{fs, path::Path};
 
 use anyhow::{Context, Result, anyhow};
+use rustix::mount::MountFlags;
+
+/// Convert mount options into the per-mount flags for a bind remount.
+///
+/// Also returns the unsupported options. The kernel ignores filesystem options and superblock flags
+/// (e.g. `sync`) in a bind remount.
+pub fn bind_mount_flags(opts: &[String]) -> (MountFlags, Vec<&str>) {
+    let mut flags = MountFlags::empty();
+    let mut unsupported = Vec::new();
+    for opt in opts {
+        match opt.as_str() {
+            "ro" => flags |= MountFlags::RDONLY,
+            "rw" => flags.remove(MountFlags::RDONLY),
+            "nosuid" => flags |= MountFlags::NOSUID,
+            "suid" => flags.remove(MountFlags::NOSUID),
+            "nodev" => flags |= MountFlags::NODEV,
+            "dev" => flags.remove(MountFlags::NODEV),
+            "noexec" => flags |= MountFlags::NOEXEC,
+            "exec" => flags.remove(MountFlags::NOEXEC),
+            "nosymfollow" => flags |= MountFlags::NOSYMFOLLOW,
+            "noatime" => flags |= MountFlags::NOATIME,
+            "nodiratime" => flags |= MountFlags::NODIRATIME,
+            "relatime" => flags |= MountFlags::RELATIME,
+            "strictatime" => flags |= MountFlags::STRICTATIME,
+            other => unsupported.push(other),
+        }
+    }
+    (flags, unsupported)
+}
 
 /// Atomically symlink a file.
 ///
@@ -48,3 +77,28 @@ pub fn atomic_symlink(original: impl AsRef<Path>, link: impl AsRef<Path>) -> Res
 
     Ok(())
 }
+
+#[cfg(test)]
+mod tests {
+    use super::*;
+
+    #[test]
+    fn bind_mount_flags_reports_unsupported_options() {
+        let opts = ["ro", "nosuid", "nosymfollow", "sync", "compress=zstd"].map(String::from);
+
+        let (flags, unsupported) = bind_mount_flags(&opts);
+
+        assert_eq!(
+            flags,
+            MountFlags::RDONLY | MountFlags::NOSUID | MountFlags::NOSYMFOLLOW
+        );
+        assert_eq!(unsupported, ["sync", "compress=zstd"]);
+    }
+
+    #[test]
+    fn bind_mount_flags_last_option_wins() {
+        let opts = ["ro", "noexec", "rw", "exec"].map(String::from);
+
+        assert_eq!(bind_mount_flags(&opts), (MountFlags::empty(), vec![]));
+    }
+}
diff --git a/pkgs/by-name/ni/nixos-init/src/init.rs b/pkgs/by-name/ni/nixos-init/src/init.rs
index 44af1979f4b2..40bc49b9cd49 100644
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
+    fs::{atomic_symlink, bind_mount_flags},
+    proc_mounts::Mounts,
+};
 
 const NIX_STORE_PATH: &str = "/nix/store";
 
@@ -77,29 +83,20 @@ fn remount_nix_store(prefix: &str, nix_store_mount_opts: &[String]) -> Result<()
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
+        let (flags, unsupported) = bind_mount_flags(nix_store_mount_opts);
+        if !unsupported.is_empty() {
+            log::warn!(
+                "Ignoring mount options that can't be set on /nix/store: {}.",
+                unsupported.join(",")
+            );
+        }
+        mount_remount(&nix_store_path, MountFlags::BIND | flags, c"")
+            .with_context(|| format!("Failed to remount {nix_store_path}"))?;
     }
 
     Ok(())
