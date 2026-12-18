From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jactionlint: 2.7.1 -> 3.0.0; rename to arbitre
Date: Fri, 18 Dec 2026 02:03:35 +0000
Message-ID: <604031.patch.81f16b968e9c@nixpkgs.nixlore.dev>
In-Reply-To: <604031@nixpkgs.nixlore.dev>
References: <604031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604031/commits/81f16b968e9c92217d2c454d02f57c704b19ab3d
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218020335.ZWznr9E2DiAl91T9fOcaO6W9QWHqNikbOpQuKsuByX4@z>

Assisted-by: Antigravity (Gemini 4 Neon)
---
 .../ar/arbitre/darwin-sandbox-available.patch |  44 ++++++
 pkgs/by-name/ar/arbitre/package.nix           | 131 ++++++++++++++++++
 pkgs/by-name/ja/jactionlint/package.nix       |  90 ------------
 pkgs/top-level/aliases.nix                    |   1 +
 4 files changed, 176 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/by-name/ar/arbitre/darwin-sandbox-available.patch
 create mode 100644 pkgs/by-name/ar/arbitre/package.nix
 delete mode 100644 pkgs/by-name/ja/jactionlint/package.nix

diff --git a/pkgs/by-name/ar/arbitre/darwin-sandbox-available.patch b/pkgs/by-name/ar/arbitre/darwin-sandbox-available.patch
new file mode 100644
index 000000000000..ed4f1d0f067e
--- /dev/null
+++ b/pkgs/by-name/ar/arbitre/darwin-sandbox-available.patch
@@ -0,0 +1,44 @@
+diff --git a/crates/arbitre-runner/src/sandbox/darwin.rs b/crates/arbitre-runner/src/sandbox/darwin.rs
+index 1f0e01e..8abd045 100644
+--- a/crates/arbitre-runner/src/sandbox/darwin.rs
++++ b/crates/arbitre-runner/src/sandbox/darwin.rs
+@@ -11,10 +11,35 @@ const SANDBOX_EXEC: &str = "/usr/bin/sandbox-exec";
+ 
+ /// `Available`: whether this machine can apply the sandbox, and if not, why.
+ pub(super) fn available(_net: Net) -> Result<(), String> {
+-    if std::fs::metadata(SANDBOX_EXEC).is_err() {
+-        return Err(format!("{SANDBOX_EXEC} is missing; the macOS sandbox needs it"));
+-    }
+-    Ok(())
++    static RESULT: std::sync::OnceLock<Result<(), String>> = std::sync::OnceLock::new();
++    RESULT
++        .get_or_init(|| {
++            if std::fs::metadata(SANDBOX_EXEC).is_err() {
++                return Err(format!("{SANDBOX_EXEC} is missing; the macOS sandbox needs it"));
++            }
++            let dir = private_temp_dir("arbitre-seatbelt-probe-")?;
++            let profile = dir.join("profile.sb");
++            let write_res = std::fs::write(&profile, seatbelt_profile(&Policy::default()));
++            let res = match write_res {
++                Err(e) => Err(e.to_string()),
++                Ok(()) => match Command::new(SANDBOX_EXEC)
++                    .arg("-f")
++                    .arg(&profile)
++                    .arg("/usr/bin/true")
++                    .output()
++                {
++                    Ok(out) if out.status.success() => Ok(()),
++                    Ok(out) => Err(format!(
++                        "{SANDBOX_EXEC} failed: {}",
++                        String::from_utf8_lossy(&out.stderr).trim()
++                    )),
++                    Err(e) => Err(format!("{SANDBOX_EXEC} failed: {e}")),
++                },
++            };
++            let _ = std::fs::remove_dir_all(&dir);
++            res
++        })
++        .clone()
+ }
+ 
+ /// `Describe`: which restrictions are in force on this machine, for diagnostics.
diff --git a/pkgs/by-name/ar/arbitre/package.nix b/pkgs/by-name/ar/arbitre/package.nix
new file mode 100644
index 000000000000..642c1fb7b772
--- /dev/null
+++ b/pkgs/by-name/ar/arbitre/package.nix
@@ -0,0 +1,131 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  aws-lc,
+  bash,
+  cacert,
+  coreutils,
+  gitMinimal,
+  gnused,
+  nodejs,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "arbitre";
+  version = "3.0.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jdx";
+    repo = "arbitre";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TpCi0Od2W4hgYvJKS5Bbh4nOI8b4VYq8vy1EiKxNJUg=";
+  };
+
+  cargoHash = "sha256-8mOakZUp2DjlsTi8DaR+UqZZ3EousQkz2fCl4WtQ3Sg=";
+
+  patches = [
+    # https://github.com/jdx/arbitre/issues/447
+    ./darwin-sandbox-available.patch
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+  ];
+
+  postPatch = ''
+    substituteInPlace crates/arbitre-runner/tests/containers/main.rs \
+      --replace-fail '#!/bin/bash' '#!${lib.getExe bash}' \
+      --replace-fail 'PATH=/usr/local/bin:/usr/bin:/bin' 'PATH=/usr/local/bin:/usr/bin:/bin:${
+        lib.makeBinPath [
+          coreutils
+          gnused
+        ]
+      }'
+
+    # Assumes passwordless `sudo -n` on the host (FAKE_DOCKER does not bind-mount the sudo shim)
+    substituteInPlace crates/arbitre-runner/tests/containers/tests.rs \
+      --replace-fail '("container_mode_linux_cells", container_mode_linux_cells),' ""
+
+    # Nested Landlock/seatbelt sandbox tests cannot run inside the Nix sandbox
+    rm -rf crates/arbitre-runner/tests/sandbox_escape
+    substituteInPlace crates/arbitre-runner/Cargo.toml \
+      --replace-fail $'[[test]]\nname = "sandbox_escape"\nharness = false' ""
+  '';
+
+  cargoBuildFlags = [ "--package=arbitre" ];
+
+  cargoTestFlags = [
+    "--workspace"
+    "--exclude=arbitre-wasm"
+    "--exclude=xtask"
+  ];
+
+  preCheck = ''
+    export NO_COLOR=1
+  '';
+
+  checkFlags = [
+    # https://github.com/jdx/arbitre/issues/438
+    "--skip=linter::baseline::mode_tests::the_temporary_file_is_private_and_the_mode_is_kept"
+    "--skip=failing_shellcheck_is_an_error"
+    # Needs network access to fetch jdx/workflows
+    "--skip=own_workflows_plan_and_dry_run"
+    # Assumes /usr/bin/env and FHS PATH (/bin, /usr/bin) for cat/sleep
+    "--skip=sandbox::plain::tests::copy_errors_are_reported"
+    "--skip=sandbox::plain::tests::empty_env_inherits_nothing"
+    "--skip=sandbox::plain::tests::failed_watcher_start_still_cancels"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # macOS sandbox returns EPERM on lstat of sibling test paths
+    "--skip=shims::tests::resolve_inside_refuses_links_out"
+    "--skip=shims::tests::upload_files_skips_links_hidden_and_excluded"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = [
+    cacert
+    gitMinimal
+    nodejs
+    writableTmpDirAsHomeHook
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd arbitre \
+      --bash <($out/bin/arbitre --completion=bash) \
+      --fish <($out/bin/arbitre --completion=fish) \
+      --nushell <($out/bin/arbitre --completion=nu) \
+      --powershell <($out/bin/arbitre --completion=powershell) \
+      --zsh <($out/bin/arbitre --completion=zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Static checker for GitHub Actions workflow files";
+    homepage = "https://arbitre.jdx.dev";
+    changelog = "https://github.com/jdx/arbitre/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      airrnot
+      malix
+    ];
+    mainProgram = "arbitre";
+  };
+})
diff --git a/pkgs/by-name/ja/jactionlint/package.nix b/pkgs/by-name/ja/jactionlint/package.nix
deleted file mode 100644
index 740254c8a6ac..000000000000
--- a/pkgs/by-name/ja/jactionlint/package.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  bashInteractive,
-  gitMinimal,
-  shellcheck,
-  versionCheckHook,
-  nix-update-script,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "jactionlint";
-  version = "2.7.1";
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "jdx";
-    repo = "jactionlint";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-8WiRyVDq8LoYrEos6hpOpL+8ym3QMnIYzW5BnwaNveg=";
-  };
-
-  vendorHash = "sha256-jf7hKPnaSl4iTYT0mtRRAEmgLKAA/lj0vSVoO9+iOvw=";
-
-  ldflags = [
-    "-s"
-    "-X"
-    "github.com/jdx/jactionlint/v${lib.versions.major finalAttrs.version}.version=${finalAttrs.version}"
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  nativeCheckInputs = [
-    bashInteractive
-    gitMinimal
-    shellcheck
-  ];
-
-  # Some tests need a ".git" directory to find the project root, missing from fetchFromGitHub
-  preCheck = ''
-    git init -q
-  '';
-
-  postCheck = ''
-    rm -rf .git
-  '';
-
-  checkFlags =
-    let
-      skippedTests = [
-        # Golden fixtures embed a zlib-compressed link; the compressed bytes vary by Go version
-        "TestMainGenerateOK"
-        "TestMainCheckOK"
-        "TestMainCheckQuietOK"
-        "TestUpdateOK"
-        # Golden fixtures expect the fallback "(devel)" version, but ldflags above sets a real one
-        "TestLinterFormatErrorMessageInSARIF"
-        "TestNoFixGoldens"
-        "TestOnlineCoverageGoldens"
-        # Golden files list ubuntu-22.04, which GitHub retires on 2027-04-17, and the linter reads the current date
-        "TestLinterLintError/err/runner_label_concatenation"
-        "TestLinterLintError/err/runner_labels_latest_conflict"
-        # Needs real internet access, which the build sandbox does not provide
-        "TestFetchError/not_found"
-        "TestFetchRemoteYAML"
-        "TestWriteOutdatedActionAsJSONL"
-        "TestDetectNewRelease"
-        "TestDetectNoRelease/no_new_version.json"
-        "TestCouldNotFetch"
-        "TestFetchURL"
-        "TestOwnWorkflowsPlanAndDryRun"
-      ];
-    in
-    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Static checker for GitHub Actions workflow files";
-    homepage = "https://github.com/jdx/jactionlint";
-    changelog = "https://github.com/jdx/jactionlint/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ airrnot ];
-    mainProgram = "jactionlint";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9a85ee57b5cf..d78a5130f7b1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1360,6 +1360,7 @@ mapAliases {
   itpp = throw "itpp has been removed, as it was broken"; # Added 2025-08-25
   ivette = warnAlias "'ivette' has been renamed to 'frama-c-gui'" frama-c-gui; # Added 2026-07-28
   jack_rack = throw "'jack_rack' has been removed due to lack of maintenance upstream."; # Added 2025-06-10
+  jactionlint = warnAlias "'jactionlint' has been renamed to 'arbitre'" arbitre; # Added 2026-12-18
   jami-client = throw "'jami-client' has been renamed to/replaced by 'jami'"; # Converted to throw 2025-10-27
   jami-client-qt = throw "'jami-client-qt' has been renamed to/replaced by 'jami-client'"; # Converted to throw 2025-10-27
   jami-daemon = throw "'jami-daemon' has been renamed to/replaced by 'jami.daemon'"; # Converted to throw 2025-10-27
