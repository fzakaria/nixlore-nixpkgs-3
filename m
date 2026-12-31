From: "Craig Furman" <craig.furman89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/74] gdscript-formatter: fix tests
Date: Thu, 31 Dec 2026 04:00:05 +0000
Message-ID: <609704.patch.3fadcf2f9963@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/3fadcf2f9963c838a260674d32d0ca378d2731df
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds https://github.com/GDQuest/GDScript-formatter/pull/388 as a patch.
---
 pkgs/by-name/gd/gdscript-formatter/388.patch  | 52 +++++++++++++++++++
 .../by-name/gd/gdscript-formatter/package.nix |  1 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/gd/gdscript-formatter/388.patch

diff --git a/pkgs/by-name/gd/gdscript-formatter/388.patch b/pkgs/by-name/gd/gdscript-formatter/388.patch
new file mode 100644
index 000000000000..346b7de5ebee
--- /dev/null
+++ b/pkgs/by-name/gd/gdscript-formatter/388.patch
@@ -0,0 +1,52 @@
+From c84259a3e2ee89ad9621b5d4c982b03a79566ce1 Mon Sep 17 00:00:00 2001
+From: Craig Furman <craig.furman89@gmail.com>
+Date: Mon, 28 Dec 2026 16:38:49 +0000
+Subject: [PATCH] Fix CLI integration test assumptions about cargo bin path
+
+In Cargo 1.100, the target directory layout changed:
+
+> Cargo now uses a new directory layout for intermediate build artifacts...
+
+This broke cli_tests.rs, e.g. as seen in https://hydra.nixos.org/build/358205700/step/1/log:
+
+```
+     Running tests/cli_tests.rs (target/x86_64-unknown-linux-gnu/release/build/gdscript-formatter/8df305c35a97459b/out/cli_tests-8df305c35a97459b)
+
+running 1 test
+test stdin_and_file_modes_apply_editorconfig_and_cli_overrides ... FAILED
+
+failures:
+
+---- stdin_and_file_modes_apply_editorconfig_and_cli_overrides stdout ----
+
+thread 'stdin_and_file_modes_apply_editorconfig_and_cli_overrides' (960) panicked at tests/cli_tests.rs:59:43:
+should start formatter: Os { code: 2, kind: NotFound, message: "No such file or directory" }
+note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
+```
+
+This commit uses a cargo env var that is set in integration tests to
+avoid depending directly on the directory structure: https://doc.rust-lang.org/cargo/reference/environment-variables.html
+---
+ tests/cli_tests.rs | 9 +--------
+ 1 file changed, 1 insertion(+), 8 deletions(-)
+
+diff --git a/tests/cli_tests.rs b/tests/cli_tests.rs
+index 3dbbb9e..e6969da 100644
+--- a/tests/cli_tests.rs
++++ b/tests/cli_tests.rs
+@@ -18,14 +18,7 @@ fn test_directory() -> std::path::PathBuf {
+ }
+ 
+ fn formatter_command(directory: &std::path::Path, args: &[&str]) -> Command {
+-    let binary = std::env::current_exe()
+-        .expect("test executable path should be available")
+-        .parent()
+-        .expect("test executable should have a parent")
+-        .parent()
+-        .expect("test executable should be in target/debug/deps")
+-        .join("gdscript-formatter");
+-    let mut command = Command::new(binary);
++    let mut command = Command::new(env!("CARGO_BIN_EXE_gdscript-formatter"));
+     command.current_dir(directory).args(args);
+     command
+ }
diff --git a/pkgs/by-name/gd/gdscript-formatter/package.nix b/pkgs/by-name/gd/gdscript-formatter/package.nix
index 581e0a27a885..c8ebbbca4803 100644
--- a/pkgs/by-name/gd/gdscript-formatter/package.nix
+++ b/pkgs/by-name/gd/gdscript-formatter/package.nix
@@ -30,6 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  patches = [ ./388.patch ];
   passthru.updateScript = nix-update-script { };
 
   meta = {
