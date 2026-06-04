From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] nixos-init: remove /bin/sh and /usr/bin/env when configured as empty
Date: Thu, 04 Jun 2026 11:17:16 +0000
Message-ID: <527922.patch.538f3ae46c20@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922/commits/538f3ae46c20f3742d504fc0a6c3d0a578750de8
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-init/src/activate.rs | 84 ++++++++++++++++++----
 1 file changed, 69 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-init/src/activate.rs b/pkgs/by-name/ni/nixos-init/src/activate.rs
index 2469587358fe..11e230669c5b 100644
--- a/pkgs/by-name/ni/nixos-init/src/activate.rs
+++ b/pkgs/by-name/ni/nixos-init/src/activate.rs
@@ -60,31 +60,44 @@ pub fn activate(prefix: &str, toplevel: impl AsRef<Path>, config: &Config) -> Re
 
 /// Set up `/usr/bin/env`, `/usr/bin/sh` and the `/bin` symlink.
 ///
-/// `/usr` is only touched when at least one of them is configured, so systems without a writable
-/// `/usr` (e.g. verity) or with a `/usr/bin` provided by a filesystem (e.g. envfs) can opt out.
+/// `None` leaves the path alone and an empty string removes it. `/usr` is only touched when at
+/// least one of them is managed, so systems without a writable `/usr` (e.g. verity) or with a
+/// `/usr/bin` provided by a filesystem (e.g. envfs) can opt out.
 fn setup_usr_layout(prefix: &str, env_binary: Option<&str>, sh_binary: Option<&str>) -> Result<()> {
     if env_binary.is_some() || sh_binary.is_some() {
         log::info!("Setting up /usr/bin...");
         setup_usrbin(prefix)?;
     }
 
-    if let Some(env_path) = env_binary {
-        log::info!("Setting up /usr/bin/env...");
-        setup_usrbinenv(prefix, env_path)?;
-    } else {
-        log::info!("No env binary provided. Not setting up /usr/bin/env.");
+    match env_binary {
+        None => log::info!("/usr/bin/env not managed by nixos-init."),
+        Some("") => {
+            log::info!("Removing /usr/bin/env...");
+            remove_usrbinenv(prefix)?;
+        }
+        Some(path) => {
+            log::info!("Setting up /usr/bin/env...");
+            setup_usrbinenv(prefix, path)?;
+        }
     }
 
-    if let Some(sh_path) = sh_binary {
-        log::info!("Setting up /bin/sh...");
-        setup_binsh(prefix, sh_path)?;
-        log::info!("Setting up /bin...");
-        setup_bin_symlink(prefix)?;
-    } else {
-        log::info!("No sh binary provided. Not setting up /bin/sh.");
+    match sh_binary {
+        None => {
+            log::info!("/bin/sh not managed by nixos-init.");
+            return Ok(());
+        }
+        Some("") => {
+            log::info!("Removing /bin/sh...");
+            remove_binsh(prefix)?;
+        }
+        Some(path) => {
+            log::info!("Setting up /bin/sh...");
+            setup_binsh(prefix, path)?;
+        }
     }
 
-    Ok(())
+    log::info!("Setting up /bin...");
+    setup_bin_symlink(prefix)
 }
 
 /// Create `/usr/bin` if it doesn't exist.
@@ -163,6 +176,14 @@ fn setup_usrbinenv(prefix: &str, env_binary: impl AsRef<Path>) -> Result<()> {
     atomic_symlink(&env_binary, usrbin_path.join("env"))
 }
 
+/// Remove `/usr/bin/env`.
+///
+/// `/usr/bin` itself is kept by `setup_usrbin` so that `/usr` is never empty, which systemd
+/// treats as a fatal boot error.
+fn remove_usrbinenv(prefix: &str) -> Result<()> {
+    remove_if_exists(&PathBuf::from(prefix).join("usr/bin/env"))
+}
+
 /// Setup /bin/sh.
 ///
 /// `/bin/sh` is an essential part of a Linux system as this path is hardcoded in the `system()` call
@@ -175,6 +196,22 @@ fn setup_binsh(prefix: &str, sh_binary: impl AsRef<Path>) -> Result<()> {
     atomic_symlink(&sh_binary, usrbin_path.join("sh"))
 }
 
+/// Remove `/bin/sh`.
+///
+/// The symlink lives in `/usr/bin`. A `sh` left in an old `/bin` directory is removed when
+/// `setup_bin_symlink` migrates it.
+fn remove_binsh(prefix: &str) -> Result<()> {
+    remove_if_exists(&PathBuf::from(prefix).join("usr/bin/sh"))
+}
+
+fn remove_if_exists(path: &Path) -> Result<()> {
+    match fs::remove_file(path) {
+        Ok(()) => Ok(()),
+        Err(e) if e.kind() == std::io::ErrorKind::NotFound => Ok(()),
+        Err(e) => Err(e).with_context(|| format!("Failed to remove {}", path.display())),
+    }
+}
+
 /// Make `/bin` a symlink to `usr/bin`.
 ///
 /// Older generations created `/bin` as a directory. Atomically exchange it with the symlink so that
@@ -327,4 +364,21 @@ mod tests {
         assert_eq!(fs::metadata(&usrbin)?.permissions().mode() & 0o777, 0o755);
         Ok(())
     }
+
+    #[test]
+    fn remove_binsh_migrates_bin_dir() -> Result<()> {
+        let prefix = tempdir()?;
+        fs::create_dir(prefix.path().join("bin"))?;
+        std::os::unix::fs::symlink(SH, prefix.path().join("bin/sh"))?;
+
+        setup_usr_layout(prefix.path().to_str().unwrap(), None, Some(""))?;
+
+        assert_eq!(
+            fs::read_link(prefix.path().join("bin"))?,
+            Path::new("usr/bin")
+        );
+        assert!(!prefix.path().join("usr/bin/sh").exists());
+        assert!(!prefix.path().join(".bin.tmp").exists());
+        Ok(())
+    }
 }
