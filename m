From: "Angelos Stylianidis" <agathangelos.stylianidis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leo-lang: 3.4.0 -> 4.5.0
Date: Sun, 15 Nov 2026 09:24:04 +0000
Message-ID: <588521.patch.b55625c40026@nixpkgs.nixlore.dev>
In-Reply-To: <588521@nixpkgs.nixlore.dev>
References: <588521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588521/commits/b55625c400262a95f74b25e80b90da4fa817fe15
X-GitHub-Login: anstylian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-remove-update-subcommand.patch       | 59 -------------------
 pkgs/by-name/le/leo-lang/package.nix          | 37 ++++++++----
 2 files changed, 26 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/by-name/le/leo-lang/0001-remove-update-subcommand.patch

diff --git a/pkgs/by-name/le/leo-lang/0001-remove-update-subcommand.patch b/pkgs/by-name/le/leo-lang/0001-remove-update-subcommand.patch
deleted file mode 100644
index bbccb5392c24..000000000000
--- a/pkgs/by-name/le/leo-lang/0001-remove-update-subcommand.patch
+++ /dev/null
@@ -1,59 +0,0 @@
-diff --git i/errors/src/errors/cli/cli_errors.rs w/errors/src/errors/cli/cli_errors.rs
-index 9e3995743b..89617d451d 100644
---- i/errors/src/errors/cli/cli_errors.rs
-+++ w/errors/src/errors/cli/cli_errors.rs
-@@ -328,6 +328,13 @@ create_messages!(
-         help: None,
-     }
- 
-+    @backtraced
-+    nix_update_build_error {
-+       args: (),
-+       msg: format!("Self update is not supported on Nix."),
-+       help: Some("Package must be updated via Nix".to_string()),
-+    }
-+
-     @backtraced
-     custom {
-         args: (msg: impl Display),
-diff --git i/leo/cli/commands/update.rs w/leo/cli/commands/update.rs
-index 156e3ccce3..83dad3139b 100644
---- i/leo/cli/commands/update.rs
-+++ w/leo/cli/commands/update.rs
-@@ -15,7 +15,6 @@
- // along with the Leo library. If not, see <https://www.gnu.org/licenses/>.
- 
- use super::*;
--use crate::cli::helpers::updater::Updater;
- 
- /// Update Leo to the latest version
- #[derive(Debug, Parser)]
-@@ -47,27 +46,6 @@ impl Command for LeoUpdate {
-     where
-         Self: Sized,
-     {
--        match self.list {
--            true => match Updater::show_available_releases() {
--                Ok(output) => tracing::info!("{output}"),
--                Err(error) => tracing::info!("Failed to list the available versions of Leo\n{error}\n"),
--            },
--            false => {
--                let result = Updater::update(!self.quiet, self.name);
--                if !self.quiet {
--                    match result {
--                        Ok(status) => {
--                            if status.uptodate() {
--                                tracing::info!("\nLeo is already on the latest version")
--                            } else if status.updated() {
--                                tracing::info!("\nLeo has updated to version {}", status.version())
--                            }
--                        }
--                        Err(e) => tracing::info!("\nFailed to update Leo to the latest version\n{e}\n"),
--                    }
--                }
--            }
--        }
--        Ok(())
-+        return Err(CliError::nix_update_build_error().into());
-     }
- }
diff --git a/pkgs/by-name/le/leo-lang/package.nix b/pkgs/by-name/le/leo-lang/package.nix
index 324c8b90807a..da559fb02ea3 100644
--- a/pkgs/by-name/le/leo-lang/package.nix
+++ b/pkgs/by-name/le/leo-lang/package.nix
@@ -4,31 +4,45 @@
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
+  aws-lc,
   openssl,
   nix-update-script,
   curl,
+  writableTmpDirAsHomeHook,
   versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "leo-lang";
-  version = "3.4.0";
+  version = "4.5.0";
 
   src = fetchFromGitHub {
     owner = "aleo-labs-protocol";
     repo = "leo";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-VDhD2devY2GPa2vGbZ0hSg1tIc6WJ5pgyDM6RsSb12U=";
+    tag = "leo-lang-v${finalAttrs.version}";
+    hash = "sha256-B+sOsWaHVM+MSiUX4R/c9HFYpPNqi6dh2e6F8NgyX70=";
     fetchSubmodules = true;
   };
 
-  patches = [ ./0001-remove-update-subcommand.patch ];
+  cargoHash = "sha256-R3+p79o03GrOt7++B6DGHmSuMrWFtQmNkT+mXRZdvdA=";
 
-  cargoHash = "sha256-PI2DviLVtlNFohRSOkGx7SQd2sh4jMKZKzw7RMKNw+o=";
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ rustPlatform.bindgenHook ];
 
-  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    aws-lc
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ curl ];
 
-  buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ curl ];
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  preCheck = ''
+    export RUST_LOG=debug
+    mkdir -p "$HOME/.aleo"
+  '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/leo";
@@ -38,15 +52,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   checkFlags = [
-    "--skip=cli::cli::tests::nested_local_dependency_run_test"
-    "--skip=cli::cli::tests::relaxed_shadowing_run_test"
-    "--skip=cli::cli::tests::relaxed_struct_shadowing_run_test"
+    # Keep only the generated CLI fixture suite disabled. Its scripts use /usr/bin/env
+    # shebangs, and patching them for Nix changes the COMMANDS files that the suite
+    # compares against fixture expectations.
+    "--skip=cli_tests::"
   ];
 
   meta = {
     description = "Functional, statically-typed programming language built for writing private applications";
     homepage = "https://github.com/aleo-labs-protocol/leo";
-    changelog = "https://github.com/aleo-labs-protocol/leo/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/aleo-labs-protocol/leo/releases/tag/leo-lang-v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ anstylian ];
     mainProgram = "leo";
     license = lib.licenses.gpl3Only;
