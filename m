From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nixos-init: read the config from boot.json on containers too
Date: Thu, 04 Jun 2026 11:17:16 +0000
Message-ID: <527922.patch.45ce4408323c@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922/commits/45ce4408323c3e926a5aff0ec65a85c6e6785527
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Containers did not get a boot.json, so nixos-init could not load its
config there. Write the bootspec for containers as well.

Their bootspec has no kernel, which the bootspec crate requires. So
only parse the nixos-init extension instead of the whole document.
---
 .../modules/system/activation/nixos-init.nix  | 42 ++++-----
 nixos/modules/system/activation/top-level.nix |  6 +-
 pkgs/by-name/ni/nixos-init/Cargo.lock         | 36 +------
 pkgs/by-name/ni/nixos-init/Cargo.toml         |  1 -
 pkgs/by-name/ni/nixos-init/src/config.rs      | 93 +++++++++++++++++--
 5 files changed, 108 insertions(+), 70 deletions(-)

diff --git a/nixos/modules/system/activation/nixos-init.nix b/nixos/modules/system/activation/nixos-init.nix
index b0558747ea0e..60c0fb5df3ab 100644
--- a/nixos/modules/system/activation/nixos-init.nix
+++ b/nixos/modules/system/activation/nixos-init.nix
@@ -10,6 +10,26 @@ let
 
   # nixos-init removes the link if the path is empty.
   pathOrEmpty = path: if path == null then "" else "${path}";
+
+  nixosInitConfig = {
+    nix_store_mount_opts = config.boot.nixStoreMountOpts;
+  }
+  // lib.optionalAttrs config.boot.kernel.enable {
+    firmware = "${config.hardware.firmware}/lib/firmware";
+  }
+  // lib.optionalAttrs config.boot.modprobeConfig.enable {
+    modprobe_binary = "${pkgs.kmod}/bin/modprobe";
+  }
+  // lib.optionalAttrs config.environment.createBinSh {
+    sh_binary = pathOrEmpty config.environment.binsh;
+  }
+  // lib.optionalAttrs config.environment.createUsrBinEnv {
+    env_binary = pathOrEmpty config.environment.usrbinenv;
+  }
+  // lib.optionalAttrs config.system.etc.overlay.enable {
+    etc_metadata_image = config.system.build.etcMetadataImage;
+    etc_basedir = config.system.build.etcBasedir;
+  };
 in
 {
   options.system.nixos-init = {
@@ -25,27 +45,7 @@ in
 
   config = lib.mkMerge [
     {
-      boot.bootspec.extensions = {
-        "org.nixos.nixos-init.v1" = {
-          nix_store_mount_opts = config.boot.nixStoreMountOpts;
-        }
-        // lib.optionalAttrs config.boot.kernel.enable {
-          firmware = "${config.hardware.firmware}/lib/firmware";
-        }
-        // lib.optionalAttrs config.boot.modprobeConfig.enable {
-          modprobe_binary = "${pkgs.kmod}/bin/modprobe";
-        }
-        // lib.optionalAttrs config.environment.createBinSh {
-          sh_binary = pathOrEmpty config.environment.binsh;
-        }
-        // lib.optionalAttrs config.environment.createUsrBinEnv {
-          env_binary = pathOrEmpty config.environment.usrbinenv;
-        }
-        // lib.optionalAttrs config.system.etc.overlay.enable {
-          etc_metadata_image = config.system.build.etcMetadataImage;
-          etc_basedir = config.system.build.etcBasedir;
-        };
-      };
+      boot.bootspec.extensions."org.nixos.nixos-init.v1" = nixosInitConfig;
     }
     (lib.mkIf cfg.enable {
       assertions = [
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 02c2158c25c8..5607d38988c3 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -44,10 +44,8 @@ let
 
     printf "%s " "''${extraDependencies[@]}" > "$out/extra-dependencies"
 
-    ${optionalString (!config.boot.isContainer) ''
-      ${config.boot.bootspec.writer}
-      ${optionalString config.boot.bootspec.enableValidation ''${config.boot.bootspec.validator} "$out/${config.boot.bootspec.filename}"''}
-    ''}
+    ${config.boot.bootspec.writer}
+    ${optionalString config.boot.bootspec.enableValidation ''${config.boot.bootspec.validator} "$out/${config.boot.bootspec.filename}"''}
   '';
 
   # Putting it all together.  This builds a store path containing
diff --git a/pkgs/by-name/ni/nixos-init/Cargo.lock b/pkgs/by-name/ni/nixos-init/Cargo.lock
index e9d0c98cb115..c04064ab1d96 100644
--- a/pkgs/by-name/ni/nixos-init/Cargo.lock
+++ b/pkgs/by-name/ni/nixos-init/Cargo.lock
@@ -14,17 +14,6 @@ version = "2.9.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "1b8e56985ec62d17e9c1001dc89c88ecd7dc08e47eba5ec7c29c7b5eeecde967"
 
-[[package]]
-name = "bootspec"
-version = "2.0.0"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "75726e2aa2b4c5a9d5c4cf3cb7f24658b6ec861616088f3ef3fb72edc0599286"
-dependencies = [
- "serde",
- "serde_json",
- "thiserror 1.0.69",
-]
-
 [[package]]
 name = "cfg-if"
 version = "1.0.1"
@@ -134,7 +123,6 @@ name = "nixos-init"
 version = "0.1.0"
 dependencies = [
  "anyhow",
- "bootspec",
  "env_logger",
  "indoc",
  "log",
@@ -166,7 +154,7 @@ dependencies = [
  "rustversion",
  "static_assertions",
  "tempfile",
- "thiserror 2.0.18",
+ "thiserror",
 ]
 
 [[package]]
@@ -291,33 +279,13 @@ dependencies = [
  "windows-sys 0.59.0",
 ]
 
-[[package]]
-name = "thiserror"
-version = "1.0.69"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "b6aaf5339b578ea85b50e080feb250a3e8ae8cfcdff9a461c9ec2904bc923f52"
-dependencies = [
- "thiserror-impl 1.0.69",
-]
-
 [[package]]
 name = "thiserror"
 version = "2.0.18"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "4288b5bcbc7920c07a1149a35cf9590a2aa808e0bc1eafaade0b80947865fbc4"
 dependencies = [
- "thiserror-impl 2.0.18",
-]
-
-[[package]]
-name = "thiserror-impl"
-version = "1.0.69"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "4fee6c4efc90059e10f81e6d42c60a18f76588c3d74cb83a0b242a2b6c7504c1"
-dependencies = [
- "proc-macro2",
- "quote",
- "syn",
+ "thiserror-impl",
 ]
 
 [[package]]
diff --git a/pkgs/by-name/ni/nixos-init/Cargo.toml b/pkgs/by-name/ni/nixos-init/Cargo.toml
index 6955ab5f091b..1476283b66e1 100644
--- a/pkgs/by-name/ni/nixos-init/Cargo.toml
+++ b/pkgs/by-name/ni/nixos-init/Cargo.toml
@@ -10,7 +10,6 @@ env_logger = { version = "0.11.8", default-features = false }
 pathrs = "0.2.2"
 serde = { version = "1.0.228", features = ["derive"] }
 serde_json = "1.0.145"
-bootspec = "2.0.0"
 xattr = "1.6.1"
 
 [dev-dependencies]
diff --git a/pkgs/by-name/ni/nixos-init/src/config.rs b/pkgs/by-name/ni/nixos-init/src/config.rs
index eb93ff34ed86..2b1491e412dd 100644
--- a/pkgs/by-name/ni/nixos-init/src/config.rs
+++ b/pkgs/by-name/ni/nixos-init/src/config.rs
@@ -3,7 +3,6 @@ use std::fs;
 use std::path::{Path, PathBuf};
 
 use anyhow::{Context, Result};
-use bootspec::BootJson;
 
 #[derive(Deserialize)]
 pub struct Config {
@@ -16,8 +15,18 @@ pub struct Config {
     pub etc_metadata_image: Option<String>,
 }
 
+/// The part of `boot.json` that nixos-init reads.
+///
+/// Only the nixos-init extension is parsed. The bootspec of systems without a kernel (e.g.
+/// containers) has no `kernel` field, which the `bootspec` crate requires.
+#[derive(Deserialize)]
+struct BootJson {
+    #[serde(rename = "org.nixos.nixos-init.v1")]
+    nixos_init: Config,
+}
+
 impl Config {
-    /// Read the config from the metadata file in the toplevel directory.
+    /// Read the config from the bootspec in the toplevel directory.
     pub fn from_toplevel(toplevel: impl AsRef<Path>, prefix: &str) -> Result<Self> {
         let bootspec_path =
             PathBuf::from(prefix).join(toplevel.as_ref().join("boot.json").strip_prefix("/")?);
@@ -26,14 +35,78 @@ impl Config {
             .context("Failed to read bootspec file")
             .and_then(|raw| serde_json::from_slice(&raw).context("Failed to read bootspec JSON"))?;
 
-        let config = boot_json
-            .extensions
-            .get("org.nixos.nixos-init.v1")
-            .context("Failed to extract nixos-init bootspec extension")
-            .and_then(|v| {
-                serde_json::from_value(v.clone()).context("Failed to deserialise config")
-            })?;
+        Ok(boot_json.nixos_init)
+    }
+}
+
+#[cfg(test)]
+mod tests {
+    use super::*;
+
+    use indoc::indoc;
+    use tempfile::tempdir;
+
+    const TOPLEVEL: &str = "/nix/store/xxx-nixos-system";
+
+    fn write_boot_json(prefix: &Path, content: &str) -> Result<()> {
+        let dir = prefix.join(TOPLEVEL.strip_prefix('/').unwrap());
+        fs::create_dir_all(&dir)?;
+        fs::write(dir.join("boot.json"), content)?;
+        Ok(())
+    }
+
+    /// Containers get a bootspec without kernel, kernelParams and initrd.
+    #[test]
+    fn kernelless_boot_json() -> Result<()> {
+        let prefix = tempdir()?;
+        write_boot_json(
+            prefix.path(),
+            indoc! {r#"
+                {
+                  "org.nixos.bootspec.v1": {
+                    "init": "/nix/store/xxx-nixos-system/init",
+                    "label": "NixOS 27.05 (Linux 6.18.67)",
+                    "system": "x86_64-linux",
+                    "toplevel": "/nix/store/xxx-nixos-system"
+                  },
+                  "org.nixos.nixos-init.v1": {
+                    "env_binary": "/nix/store/xxx-coreutils/bin/env",
+                    "nix_store_mount_opts": ["ro"],
+                    "sh_binary": "/nix/store/xxx-bash/bin/sh"
+                  },
+                  "org.nixos.specialisation.v1": {}
+                }
+            "#},
+        )?;
+
+        let config = Config::from_toplevel(TOPLEVEL, prefix.path().to_str().unwrap())?;
+
+        assert_eq!(config.nix_store_mount_opts, ["ro"]);
+        assert_eq!(
+            config.sh_binary.as_deref(),
+            Some("/nix/store/xxx-bash/bin/sh")
+        );
+        assert_eq!(config.firmware, None);
+        assert_eq!(config.modprobe_binary, None);
+        Ok(())
+    }
+
+    #[test]
+    fn missing_extension() -> Result<()> {
+        let prefix = tempdir()?;
+        write_boot_json(
+            prefix.path(),
+            r#"{"org.nixos.bootspec.v1": {"system": "x86_64-linux"}}"#,
+        )?;
+
+        let err = Config::from_toplevel(TOPLEVEL, prefix.path().to_str().unwrap())
+            .err()
+            .expect("config without the nixos-init extension must not load");
 
-        Ok(config)
+        assert!(
+            format!("{err:#}").contains("org.nixos.nixos-init.v1"),
+            "unexpected error: {err:#}"
+        );
+        Ok(())
     }
 }
