From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] nixos-init: clear stale /.bin.tmp when migrating /bin, see #603960
Date: Thu, 24 Dec 2026 09:06:23 +0000
Message-ID: <606823.patch.a4cf60db237d@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/a4cf60db237d50f05cf8b911ed2e5936883eb7bd
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090623.OPLghg_X9elOj0-RuGKg2zt3UOWiMSz3cxUSxTjy-Ek@z>

---
 pkgs/by-name/ni/nixos-init/src/activate.rs | 65 +++++++++++++++++++---
 1 file changed, 57 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-init/src/activate.rs b/pkgs/by-name/ni/nixos-init/src/activate.rs
index 834c8e152fad..304d8a9400ad 100644
--- a/pkgs/by-name/ni/nixos-init/src/activate.rs
+++ b/pkgs/by-name/ni/nixos-init/src/activate.rs
@@ -149,30 +149,39 @@ fn setup_binsh(prefix: &str, sh_binary: impl AsRef<Path>) -> Result<()> {
 
 /// Make `/bin` a symlink to `usr/bin`.
 ///
-/// Older generations created `/bin` as a directory that only contains `sh`. Atomically exchange it
-/// with the symlink so that `/bin/sh` never disappears.
+/// Older generations created `/bin` as a directory. Atomically exchange it with the symlink so that
+/// `/bin/sh` never disappears.
 fn setup_bin_symlink(prefix: &str) -> Result<()> {
     let bin_path = PathBuf::from(prefix).join("bin");
+    let tmp_path = PathBuf::from(prefix).join(".bin.tmp");
+
+    // A previous failed activation can leave this behind.
+    remove_old_bin(&tmp_path);
 
     if bin_path.is_symlink() || !bin_path.is_dir() {
         return atomic_symlink("usr/bin", bin_path);
     }
 
-    let tmp_path = PathBuf::from(prefix).join(".bin.tmp");
     std::os::unix::fs::symlink("usr/bin", &tmp_path)
         .with_context(|| format!("Failed to create {}", tmp_path.display()))?;
     Root::open(prefix)
         .with_context(|| format!("Failed to open prefix {prefix}"))?
         .rename(".bin.tmp", "bin", RenameFlags::RENAME_EXCHANGE)
         .context("Failed to exchange /bin with a symlink")?;
-    // /bin is already migrated at this point, so failing to clean up must not fail the boot.
-    if let Err(err) = fs::remove_file(tmp_path.join("sh")).and_then(|()| fs::remove_dir(&tmp_path))
-    {
-        log::warn!("Failed to remove old /bin at {}: {err}", tmp_path.display());
-    }
+    remove_old_bin(&tmp_path);
     Ok(())
 }
 
+/// Failing to clean up only logs a warning, because it must not fail the boot.
+fn remove_old_bin(path: &Path) {
+    match fs::remove_dir_all(path) {
+        Err(err) if err.kind() != std::io::ErrorKind::NotFound => {
+            log::warn!("Failed to remove old /bin at {}: {err}", path.display());
+        }
+        _ => {}
+    }
+}
+
 #[cfg(test)]
 mod tests {
     use super::*;
@@ -202,6 +211,46 @@ mod tests {
         Ok(())
     }
 
+    #[test]
+    fn binsh_migrates_bin_dir_with_extra_entries() -> Result<()> {
+        let prefix = tempdir()?;
+        fs::create_dir(prefix.path().join("bin"))?;
+        std::os::unix::fs::symlink(SH, prefix.path().join("bin/sh"))?;
+        std::os::unix::fs::symlink(ENV, prefix.path().join("bin/env"))?;
+
+        setup_usr_layout(prefix.path().to_str().unwrap(), None, Some(SH))?;
+
+        assert_eq!(
+            fs::read_link(prefix.path().join("bin"))?,
+            Path::new("usr/bin")
+        );
+        assert!(!prefix.path().join(".bin.tmp").exists());
+        Ok(())
+    }
+
+    #[test]
+    fn binsh_clears_stale_tmp_dir() -> Result<()> {
+        for bin_is_dir in [true, false] {
+            let prefix = tempdir()?;
+            if bin_is_dir {
+                fs::create_dir(prefix.path().join("bin"))?;
+            } else {
+                std::os::unix::fs::symlink("usr/bin", prefix.path().join("bin"))?;
+            }
+            fs::create_dir(prefix.path().join(".bin.tmp"))?;
+            fs::write(prefix.path().join(".bin.tmp/leftover"), "")?;
+
+            setup_usr_layout(prefix.path().to_str().unwrap(), None, Some(SH))?;
+
+            assert_eq!(
+                fs::read_link(prefix.path().join("bin"))?,
+                Path::new("usr/bin")
+            );
+            assert!(!prefix.path().join(".bin.tmp").exists());
+        }
+        Ok(())
+    }
+
     #[test]
     fn no_sh_leaves_usr_and_bin_alone() -> Result<()> {
         let prefix = tempdir()?;
