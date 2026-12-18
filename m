From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arbitre: 3.0.0 -> 3.1.0
Date: Fri, 18 Dec 2026 02:03:36 +0000
Message-ID: <604031.patch.6d2bf191ab0e@nixpkgs.nixlore.dev>
In-Reply-To: <604031@nixpkgs.nixlore.dev>
References: <604031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604031/commits/6d2bf191ab0e228a93802e0e327e5180079842b1
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218020336.iL8bhY35iE28ySK4PzSvrvqtDsmH1e-ntb-yOkHIQi0@z>

Assisted-by: Antigravity (Gemini Helium)
---
 .../ar/arbitre/darwin-sandbox-available.patch | 44 -------------------
 pkgs/by-name/ar/arbitre/package.nix           | 35 ++-------------
 2 files changed, 4 insertions(+), 75 deletions(-)
 delete mode 100644 pkgs/by-name/ar/arbitre/darwin-sandbox-available.patch

diff --git a/pkgs/by-name/ar/arbitre/darwin-sandbox-available.patch b/pkgs/by-name/ar/arbitre/darwin-sandbox-available.patch
deleted file mode 100644
index ed4f1d0f067e..000000000000
--- a/pkgs/by-name/ar/arbitre/darwin-sandbox-available.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-diff --git a/crates/arbitre-runner/src/sandbox/darwin.rs b/crates/arbitre-runner/src/sandbox/darwin.rs
-index 1f0e01e..8abd045 100644
---- a/crates/arbitre-runner/src/sandbox/darwin.rs
-+++ b/crates/arbitre-runner/src/sandbox/darwin.rs
-@@ -11,10 +11,35 @@ const SANDBOX_EXEC: &str = "/usr/bin/sandbox-exec";
- 
- /// `Available`: whether this machine can apply the sandbox, and if not, why.
- pub(super) fn available(_net: Net) -> Result<(), String> {
--    if std::fs::metadata(SANDBOX_EXEC).is_err() {
--        return Err(format!("{SANDBOX_EXEC} is missing; the macOS sandbox needs it"));
--    }
--    Ok(())
-+    static RESULT: std::sync::OnceLock<Result<(), String>> = std::sync::OnceLock::new();
-+    RESULT
-+        .get_or_init(|| {
-+            if std::fs::metadata(SANDBOX_EXEC).is_err() {
-+                return Err(format!("{SANDBOX_EXEC} is missing; the macOS sandbox needs it"));
-+            }
-+            let dir = private_temp_dir("arbitre-seatbelt-probe-")?;
-+            let profile = dir.join("profile.sb");
-+            let write_res = std::fs::write(&profile, seatbelt_profile(&Policy::default()));
-+            let res = match write_res {
-+                Err(e) => Err(e.to_string()),
-+                Ok(()) => match Command::new(SANDBOX_EXEC)
-+                    .arg("-f")
-+                    .arg(&profile)
-+                    .arg("/usr/bin/true")
-+                    .output()
-+                {
-+                    Ok(out) if out.status.success() => Ok(()),
-+                    Ok(out) => Err(format!(
-+                        "{SANDBOX_EXEC} failed: {}",
-+                        String::from_utf8_lossy(&out.stderr).trim()
-+                    )),
-+                    Err(e) => Err(format!("{SANDBOX_EXEC} failed: {e}")),
-+                },
-+            };
-+            let _ = std::fs::remove_dir_all(&dir);
-+            res
-+        })
-+        .clone()
- }
- 
- /// `Describe`: which restrictions are in force on this machine, for diagnostics.
diff --git a/pkgs/by-name/ar/arbitre/package.nix b/pkgs/by-name/ar/arbitre/package.nix
index 642c1fb7b772..547e1381d9bb 100644
--- a/pkgs/by-name/ar/arbitre/package.nix
+++ b/pkgs/by-name/ar/arbitre/package.nix
@@ -6,11 +6,8 @@
   installShellFiles,
   pkg-config,
   aws-lc,
-  bash,
   cacert,
-  coreutils,
   gitMinimal,
-  gnused,
   nodejs,
   writableTmpDirAsHomeHook,
   versionCheckHook,
@@ -19,22 +16,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "arbitre";
-  version = "3.0.0";
+  version = "3.1.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "arbitre";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TpCi0Od2W4hgYvJKS5Bbh4nOI8b4VYq8vy1EiKxNJUg=";
+    hash = "sha256-v6kC1LjasvsMu6r2qyJrMW+Tu7pcJFD/37kKa+9OzIM=";
   };
 
-  cargoHash = "sha256-8mOakZUp2DjlsTi8DaR+UqZZ3EousQkz2fCl4WtQ3Sg=";
-
-  patches = [
-    # https://github.com/jdx/arbitre/issues/447
-    ./darwin-sandbox-available.patch
-  ];
+  cargoHash = "sha256-XGywepkN3/KadbgtJvPJtHHe4sgOxEH7V/46cbZeLNY=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -46,19 +38,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postPatch = ''
-    substituteInPlace crates/arbitre-runner/tests/containers/main.rs \
-      --replace-fail '#!/bin/bash' '#!${lib.getExe bash}' \
-      --replace-fail 'PATH=/usr/local/bin:/usr/bin:/bin' 'PATH=/usr/local/bin:/usr/bin:/bin:${
-        lib.makeBinPath [
-          coreutils
-          gnused
-        ]
-      }'
-
-    # Assumes passwordless `sudo -n` on the host (FAKE_DOCKER does not bind-mount the sudo shim)
-    substituteInPlace crates/arbitre-runner/tests/containers/tests.rs \
-      --replace-fail '("container_mode_linux_cells", container_mode_linux_cells),' ""
-
     # Nested Landlock/seatbelt sandbox tests cannot run inside the Nix sandbox
     rm -rf crates/arbitre-runner/tests/sandbox_escape
     substituteInPlace crates/arbitre-runner/Cargo.toml \
@@ -73,20 +52,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--exclude=xtask"
   ];
 
+  # bg::tests::a_panicking_background_step_fails_the_job asserts plain-text summary output
   preCheck = ''
     export NO_COLOR=1
   '';
 
   checkFlags = [
-    # https://github.com/jdx/arbitre/issues/438
-    "--skip=linter::baseline::mode_tests::the_temporary_file_is_private_and_the_mode_is_kept"
-    "--skip=failing_shellcheck_is_an_error"
     # Needs network access to fetch jdx/workflows
     "--skip=own_workflows_plan_and_dry_run"
-    # Assumes /usr/bin/env and FHS PATH (/bin, /usr/bin) for cat/sleep
-    "--skip=sandbox::plain::tests::copy_errors_are_reported"
-    "--skip=sandbox::plain::tests::empty_env_inherits_nothing"
-    "--skip=sandbox::plain::tests::failed_watcher_start_still_cancels"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # macOS sandbox returns EPERM on lstat of sibling test paths
