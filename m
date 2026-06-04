From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] nixos-init: remove /bin/sh and /usr/bin/env when configured as empty
Date: Thu, 04 Jun 2026 11:17:14 +0000
Message-ID: <527922.patch.d9e2fc149d5c@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922/commits/d9e2fc149d5c13bde3bee9d4e8c4898459eb2f73
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/activation/nixos-init.nix      |  27 +++-
 pkgs/by-name/ni/nixos-init/src/activate.rs | 171 ++++++++++++++++++---
 2 files changed, 175 insertions(+), 23 deletions(-)

diff --git a/nixos/tests/activation/nixos-init.nix b/nixos/tests/activation/nixos-init.nix
index 30f125231ac8..9f6ce5d03de5 100644
--- a/nixos/tests/activation/nixos-init.nix
+++ b/nixos/tests/activation/nixos-init.nix
@@ -21,7 +21,11 @@
     };
 
   testScript =
-    { nodes, ... }: # python
+    { nodes, ... }:
+    let
+      activate = "${nodes.machine.system.nixos-init.package}/bin/activate";
+    in
+    # python
     ''
       with subtest("init"):
         with subtest("/nix/store is mounted with the correct options"):
@@ -40,6 +44,27 @@
         t.assertEqual("${nodes.machine.environment.binsh}", machine.succeed("readlink /bin/sh").strip())
 
       machine.wait_for_unit("multi-user.target")
+
+      with subtest("a read-only modprobe path doesn't prevent setting up /usr/bin/env"):
+        machine.succeed("rm /usr/bin/env")
+        machine.succeed(
+          "unshare --mount sh -c '"
+          "mount --bind -o ro /proc/sys/kernel/modprobe /proc/sys/kernel/modprobe && "
+          "exec ${activate} ${nodes.machine.system.build.toplevel}'"
+        )
+        t.assertEqual("${nodes.machine.environment.usrbinenv}", machine.succeed("readlink /usr/bin/env").strip())
+
+      with subtest("removing /usr/bin/env and /bin/sh tolerates a read-only root"):
+        machine.succeed("mkdir /root/toplevel")
+        machine.succeed(
+          """echo '{"org.nixos.nixos-init.v1": {"nix_store_mount_opts": [], "env_binary": "", "sh_binary": ""}}' > /root/toplevel/boot.json"""
+        )
+        machine.succeed(
+          "unshare --mount sh -c '"
+          "mount -o remount,bind,ro / && mount -t tmpfs tmpfs /run && "
+          "exec ${activate} /root/toplevel'"
+        )
+
       with subtest("systemd state passing"):
         systemd_analyze_output = machine.succeed("systemd-analyze")
         print(systemd_analyze_output)
diff --git a/pkgs/by-name/ni/nixos-init/src/activate.rs b/pkgs/by-name/ni/nixos-init/src/activate.rs
index 2469587358fe..24c53e7ff6dc 100644
--- a/pkgs/by-name/ni/nixos-init/src/activate.rs
+++ b/pkgs/by-name/ni/nixos-init/src/activate.rs
@@ -39,52 +39,104 @@ pub fn activate(prefix: &str, toplevel: impl AsRef<Path>, config: &Config) -> Re
 
     if let Some(modprobe_binary) = &config.modprobe_binary {
         log::info!("Setting up modprobe...");
-        setup_modprobe(modprobe_binary)?;
+        log_failure(setup_modprobe(modprobe_binary));
     } else {
         log::info!("No modprobe binary provided. Not setting up modprobe.");
     }
 
     if let Some(firmware) = &config.firmware {
         log::info!("Setting up firmware search paths...");
-        setup_firmware_search_path(firmware)?;
+        log_failure(setup_firmware_search_path(firmware));
     } else {
         log::info!("No firmware path provided. Not setting up firmware search paths.");
     }
 
-    setup_usr_layout(
-        prefix,
-        config.env_binary.as_deref(),
-        config.sh_binary.as_deref(),
-    )
+    let env_binary = config.env_binary.as_deref();
+    let sh_binary = config.sh_binary.as_deref();
+    let only_removes = [env_binary, sh_binary]
+        .into_iter()
+        .flatten()
+        .all(str::is_empty);
+
+    match setup_usr_layout(prefix, env_binary, sh_binary) {
+        Err(err) if only_removes && is_read_only_filesystem(&err) => {
+            log::warn!("Not removing /usr/bin/env or /bin/sh: {err:#}");
+            Ok(())
+        }
+        result => result,
+    }
+}
+
+/// The kernel paths can be read-only, e.g. in a container, which must not prevent the remaining
+/// activation steps from running.
+fn log_failure(result: Result<()>) {
+    if let Err(err) = result {
+        log::warn!("{err:#}");
+    }
+}
+
+fn is_read_only_filesystem(err: &anyhow::Error) -> bool {
+    err.downcast_ref::<std::io::Error>()
+        .is_some_and(|err| err.kind() == std::io::ErrorKind::ReadOnlyFilesystem)
 }
 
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
+    match (
+        apply_env_binary(prefix, env_binary),
+        apply_sh_binary(prefix, sh_binary),
+    ) {
+        (Err(env_err), Err(sh_err)) => {
+            Err(env_err.context(format!("Failed to set up both links: {sh_err:#}")))
+        }
+        (env_result, sh_result) => env_result.and(sh_result),
     }
+}
 
-    if let Some(sh_path) = sh_binary {
-        log::info!("Setting up /bin/sh...");
-        setup_binsh(prefix, sh_path)?;
-        log::info!("Setting up /bin...");
-        setup_bin_symlink(prefix)?;
-    } else {
-        log::info!("No sh binary provided. Not setting up /bin/sh.");
+fn apply_env_binary(prefix: &str, env_binary: Option<&str>) -> Result<()> {
+    match env_binary {
+        None => {
+            log::info!("/usr/bin/env not managed by nixos-init.");
+            Ok(())
+        }
+        Some("") => {
+            log::info!("Removing /usr/bin/env...");
+            remove_usrbinenv(prefix)
+        }
+        Some(path) => {
+            log::info!("Setting up /usr/bin/env...");
+            setup_usrbinenv(prefix, path)
+        }
     }
+}
 
-    Ok(())
+fn apply_sh_binary(prefix: &str, sh_binary: Option<&str>) -> Result<()> {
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
+    }
+
+    log::info!("Setting up /bin...");
+    setup_bin_symlink(prefix)
 }
 
 /// Create `/usr/bin` if it doesn't exist.
@@ -163,6 +215,14 @@ fn setup_usrbinenv(prefix: &str, env_binary: impl AsRef<Path>) -> Result<()> {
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
@@ -175,6 +235,22 @@ fn setup_binsh(prefix: &str, sh_binary: impl AsRef<Path>) -> Result<()> {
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
@@ -304,6 +380,40 @@ mod tests {
         Ok(())
     }
 
+    #[test]
+    fn env_failure_does_not_prevent_sh() -> Result<()> {
+        let prefix = tempdir()?;
+        fs::create_dir_all(prefix.path().join("usr/bin/env"))?;
+
+        let result = setup_usr_layout(prefix.path().to_str().unwrap(), Some(ENV), Some(SH));
+
+        assert!(result.is_err());
+        assert_eq!(
+            fs::read_link(prefix.path().join("usr/bin/sh"))?,
+            Path::new(SH)
+        );
+        assert_eq!(
+            fs::read_link(prefix.path().join("bin"))?,
+            Path::new("usr/bin")
+        );
+        Ok(())
+    }
+
+    #[test]
+    fn env_and_sh_failures_are_both_reported() -> Result<()> {
+        let prefix = tempdir()?;
+        fs::create_dir_all(prefix.path().join("usr/bin/env"))?;
+        fs::create_dir_all(prefix.path().join("usr/bin/sh"))?;
+
+        let err = setup_usr_layout(prefix.path().to_str().unwrap(), Some(ENV), Some(SH))
+            .expect_err("both links are blocked by a directory");
+
+        let message = format!("{err:#}");
+        assert!(message.contains("usr/bin/env"), "{message}");
+        assert!(message.contains("usr/bin/sh"), "{message}");
+        Ok(())
+    }
+
     #[test]
     fn usrbin_keeps_existing_mode() -> Result<()> {
         let prefix = tempdir()?;
@@ -327,4 +437,21 @@ mod tests {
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
