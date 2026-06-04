From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] nixos-init: add activate entrypoint
Date: Thu, 04 Jun 2026 11:17:14 +0000
Message-ID: <527922.patch.c1fb269e11f6@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922/commits/c1fb269e11f65c3bb1b7e87b01735f07a0b6fc76
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose activate() as a standalone bin/activate entrypoint so it can
be invoked from outside the initrd.
---
 pkgs/by-name/ni/nixos-init/package.nix     |  1 +
 pkgs/by-name/ni/nixos-init/src/activate.rs | 24 ++++++++++++++++++++--
 pkgs/by-name/ni/nixos-init/src/lib.rs      |  2 +-
 pkgs/by-name/ni/nixos-init/src/main.rs     |  5 ++++-
 4 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-init/package.nix b/pkgs/by-name/ni/nixos-init/package.nix
index 85d394e10485..752f57d0b328 100644
--- a/pkgs/by-name/ni/nixos-init/package.nix
+++ b/pkgs/by-name/ni/nixos-init/package.nix
@@ -45,6 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   binaries = [
+    "activate"
     "initrd-init"
     "find-etc"
     "clear-etc-opaque"
diff --git a/pkgs/by-name/ni/nixos-init/src/activate.rs b/pkgs/by-name/ni/nixos-init/src/activate.rs
index 304d8a9400ad..ff0c8b3825fc 100644
--- a/pkgs/by-name/ni/nixos-init/src/activate.rs
+++ b/pkgs/by-name/ni/nixos-init/src/activate.rs
@@ -1,14 +1,34 @@
 use std::{
-    fs,
+    env, fs,
     os::unix::fs::PermissionsExt,
     path::{Path, PathBuf},
 };
 
-use anyhow::{Context, Result};
+use anyhow::{Context, Result, bail};
 use pathrs::{Root, flags::RenameFlags};
 
 use crate::{config::Config, fs::atomic_symlink};
 
+/// Entrypoint for the `activate` binary.
+///
+/// Activate a `NixOS` system configuration on the running system.
+pub fn activate_main() -> Result<()> {
+    let args: Vec<String> = env::args().collect();
+
+    if args.len() != 2 {
+        bail!("Usage: {} <toplevel>", args[0]);
+    }
+
+    // Canonicalize so /run/current-system points at the resolved store path.
+    let toplevel = fs::canonicalize(&args[1])
+        .with_context(|| format!("Failed to canonicalize toplevel path {}", args[1]))?;
+
+    let config =
+        Config::from_toplevel(&toplevel, "/").context("Failed to load nixos-init config")?;
+
+    activate("/", &toplevel, &config)
+}
+
 /// Activate the system.
 ///
 /// This runs both during boot and during re-activation initiated by switch-to-configuration.
diff --git a/pkgs/by-name/ni/nixos-init/src/lib.rs b/pkgs/by-name/ni/nixos-init/src/lib.rs
index bbb4abdb829b..1f66486d9921 100644
--- a/pkgs/by-name/ni/nixos-init/src/lib.rs
+++ b/pkgs/by-name/ni/nixos-init/src/lib.rs
@@ -15,7 +15,7 @@ use std::path::{Path, PathBuf};
 use anyhow::{Context, Result, bail};
 
 pub use crate::{
-    activate::activate,
+    activate::{activate, activate_main},
     env_generator::env_generator,
     etc_overlay::clear_etc_opaque,
     find_etc::find_etc,
diff --git a/pkgs/by-name/ni/nixos-init/src/main.rs b/pkgs/by-name/ni/nixos-init/src/main.rs
index bef10017f1ea..574f7f45e4b9 100644
--- a/pkgs/by-name/ni/nixos-init/src/main.rs
+++ b/pkgs/by-name/ni/nixos-init/src/main.rs
@@ -2,7 +2,9 @@ use std::{env, io::Write, process::ExitCode};
 
 use log::Level;
 
-use nixos_init::{clear_etc_opaque, env_generator, find_etc, initrd_init, resolve_in_root};
+use nixos_init::{
+    activate_main, clear_etc_opaque, env_generator, find_etc, initrd_init, resolve_in_root,
+};
 
 fn main() -> ExitCode {
     let arg0 = env::args()
@@ -12,6 +14,7 @@ fn main() -> ExitCode {
 
     setup_logger();
     let entrypoint = match arg0.as_str() {
+        "activate" => activate_main,
         "clear-etc-opaque" => clear_etc_opaque,
         "find-etc" => find_etc,
         "resolve-in-root" => resolve_in_root,
