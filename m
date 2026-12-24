From: "IceDBorn" <git.outsider841@simplelogin.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] me3: 0.13.0 -> 0.14.0
Date: Thu, 24 Dec 2026 14:03:21 +0000
Message-ID: <606931.patch.a80ca6f4412e@nixpkgs.nixlore.dev>
In-Reply-To: <606931@nixpkgs.nixlore.dev>
References: <606931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606931/commits/a80ca6f4412ed2c3110bea18e9b2067d001b6d03
X-GitHub-Login: IceDBorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/me/me3/package.nix     | 14 +++--
 pkgs/by-name/me/me3/steam-run.patch | 81 ++++++++++++++++++-----------
 2 files changed, 61 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/me/me3/package.nix b/pkgs/by-name/me/me3/package.nix
index 78b1d37d1411..5e3e139d1fdc 100644
--- a/pkgs/by-name/me/me3/package.nix
+++ b/pkgs/by-name/me/me3/package.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  version = "0.13.0";
+  version = "0.14.0";
 
   # me3 creates a pipe under /tmp needed by the compat tool subprocess
   steam-run =
@@ -22,10 +22,10 @@ let
     owner = "garyttierney";
     repo = "me3";
     tag = "v${version}";
-    sha256 = "sha256-OgAJGzjt+VDjbyY3uOjX3M5HajXbdoF1YJFAgwiZ03o=";
+    sha256 = "sha256-iv5wqwsyhTx9t5FPvh9h6+YfKHh2ho5H9JVPiE2A970=";
   };
 
-  cargoHash = "sha256-e6tytA15kY58efmG3mIgZpTTa11Ijwl8u+NIBdYmha8=";
+  cargoHash = "sha256-0ka9KLgy6TJoLPKCOk/nUrHRrunykolaz/fw2Lq6MOE=";
 
   me3-cli = rustPlatform.buildRustPackage (final: {
     inherit cargoHash version src;
@@ -62,6 +62,14 @@ let
     CARGO_TARGET_X86_64_PC_WINDOWS_GNU_RUSTFLAGS = "-Clink-arg=-lmcfgthread";
     RUSTC_BOOTSTRAP = 1;
 
+    # The vendored mimalloc-sys git crate lacks the C sources from its repo; keep rev in sync with Cargo.lock
+    MIMALLOC_SRC_DIR = fetchFromGitHub {
+      owner = "microsoft";
+      repo = "mimalloc";
+      rev = "d152301e379fd5040408a9a1f60b4b0db9811ab4";
+      hash = "sha256-/R9tNeeCFZPK5MXVKDrimT9wNNa92vUHQM67EHBbOAE=";
+    };
+
     cargoBuildFlags = [
       "--package"
       "me3-launcher"
diff --git a/pkgs/by-name/me/me3/steam-run.patch b/pkgs/by-name/me/me3/steam-run.patch
index 3f3560825f01..a0863dd0f272 100644
--- a/pkgs/by-name/me/me3/steam-run.patch
+++ b/pkgs/by-name/me/me3/steam-run.patch
@@ -1,24 +1,28 @@
---- a/crates/cli/src/commands/launch/strategy/compat_tool.rs    2026-09-03 14:05:16.759188723 -0400
-+++ b/crates/cli/src/commands/launch/strategy/compat_tool.rs    2026-09-03 14:06:00.351497967 -0400
-@@ -206,17 +206,6 @@
-         command.env("STEAM_COMPAT_DATA_PATH", prefix_path);
-         command.env("STEAM_COMPAT_APP_ID", app_id.to_string());
+diff --git a/crates/cli/src/commands/launch/strategy/compat_tool.rs b/crates/cli/src/commands/launch/strategy/compat_tool.rs
+index 5e361ba..51f7098 100644
+--- a/crates/cli/src/commands/launch/strategy/compat_tool.rs
++++ b/crates/cli/src/commands/launch/strategy/compat_tool.rs
+@@ -260,7 +260,7 @@ impl CompatToolLaunchStrategy {
+         tool_paths: Vec<String>,
+         app_id: u32,
+         base_dirs: Vec<PathBuf>,
+-    ) -> color_eyre::Result<()> {
++    ) -> color_eyre::Result<OsString> {
+         // <https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/steam-compat-tool-interface.md>
+         command.env("STEAM_COMPAT_CLIENT_INSTALL_PATH", steam.path());
+         command.env("STEAM_COMPAT_INSTALL_PATH", install_dir);
+@@ -330,9 +330,7 @@ impl CompatToolLaunchStrategy {
+ 
+         debug!(?ld_preload, "setting new LD_PRELOAD");
  
--        let mut ld_preload = steam
--            .path()
--            .join("ubuntu12_64/gameoverlayrenderer.so")
--            .into_os_string();
--
--        if let Some(existing_ld_preload) = std::env::var_os("LD_PRELOAD") {
--            ld_preload.push(" ");
--            ld_preload.push(&existing_ld_preload);
--        }
--
 -        command.env("LD_PRELOAD", ld_preload);
-         Ok(())
+-
+-        Ok(())
++        Ok(ld_preload)
      }
  }
-@@ -279,10 +268,23 @@
+ 
+@@ -394,18 +392,15 @@ impl LaunchStrategy for CompatToolLaunchStrategy {
              tool = parent_tool;
          }
  
@@ -26,24 +30,39 @@
 -            args.pop_front()
 -                .ok_or_eyre("Compat Tool produced invalid command")?,
 -        );
-+        let mut ld_preload = OsString::from("LD_PRELOAD=");
-+        ld_preload.push(steam.path().join("ubuntu12_64/gameoverlayrenderer.so"));
-+
-+        if let Some(existing_ld_preload) = std::env::var_os("LD_PRELOAD") {
-+            ld_preload.push(" ");
-+            ld_preload.push(&existing_ld_preload);
-+        }
-+
+-        command.args(args);
+-        command.arg(exe);
+-        command.arg("--");
+-        command.args(exe_args);
 +        let program = args
 +            .pop_front()
 +            .ok_or_eyre("Compat Tool produced invalid command")?;
-+
+ 
+         base_dirs.push(exe.parent().unwrap().to_path_buf());
+ 
+-        Self::setup_steam_linux_runtime_env(
 +        let mut command = Command::new("@steamRun@");
++
++        let ld_preload = Self::setup_steam_linux_runtime_env(
+             &mut command,
+             steam,
+             install_dir,
+@@ -414,6 +409,18 @@ impl LaunchStrategy for CompatToolLaunchStrategy {
+             app_id,
+             base_dirs,
+         )?;
++
++        let mut ld_preload_arg = OsString::from("LD_PRELOAD=");
++        ld_preload_arg.push(ld_preload);
++
 +        command.env_remove("LD_PRELOAD");
 +        command.arg("env");
-+        command.arg(ld_preload);
++        command.arg(ld_preload_arg);
 +        command.arg(program);
-         command.args(args);
-         command.arg(exe);
-         command.arg("--");
-
++        command.args(args);
++        command.arg(exe);
++        command.arg("--");
++        command.args(exe_args);
+         Ok(command)
+     }
+ }
