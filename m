From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] cuenv: init at 0.94.0
Date: Sat, 21 Nov 2026 12:32:49 +0000
Message-ID: <591265.patch.fb4b3ad61c74@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/fb4b3ad61c7480350fc44e1e184b49cbe5b71463
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123249.wpdTe6tiDNs7iTYRtiBbKqLQ4VDIncPThxXuK6wiB1M@z>

---
 pkgs/by-name/cu/cuenv/package.nix | 104 ++++++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/cu/cuenv/package.nix

diff --git a/pkgs/by-name/cu/cuenv/package.nix b/pkgs/by-name/cu/cuenv/package.nix
new file mode 100644
index 000000000000..b402721ca39f
--- /dev/null
+++ b/pkgs/by-name/cu/cuenv/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  rustPackages_1_100,
+  fetchFromGitHub,
+  pkg-config,
+  sqlite,
+  xz,
+  zstd,
+  versionCheckHook,
+  cacert,
+  cue,
+  fish,
+  gitMinimal,
+  util-linux,
+  zsh,
+  nix-update-script,
+}:
+
+rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cuenv";
+  version = "0.94.0";
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "cuenv";
+    repo = "cuenv";
+    tag = finalAttrs.version;
+    hash = "sha256-NHiK/3W1H9u5YseyRyzawVILPoHoTd7d+xx7H2hn6+U=";
+  };
+
+  cargoHash = "sha256-QOQW6Y5W7fA+g+TfJTMycNCkBaoSDXovEPoNGllMr64=";
+
+  cargoBuildFlags = [ "--package=cuenv" ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    sqlite
+    xz
+    zstd
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  # Build test binaries with upstream's lightweight `ci` profile (no LTO, no
+  # debuginfo) so compiling the workspace test binaries stays fast.
+  checkType = "ci";
+  env.CARGO_PROFILE_CI_DEBUG = "0";
+
+  # Upstream runs tests with nextest; its process-per-test model avoids
+  # ETXTBSY ("Text file busy") races when parallel tests write and exec
+  # temporary shell scripts (and isolates process-global state like cwd).
+  useNextest = true;
+
+  # nextest's libtest emulation takes `--skip PATTERN`, not `--skip=`
+  checkFlags = [
+    # Requires network
+    "--skip"
+    "every_instance_of_the_repository_evaluates"
+    # Requires PowerShell (`CUENV_TEST_PWSH`)
+    "--skip"
+    "powershell_export_keeps_quotes_and_expressions_literal"
+    "--skip"
+    "powershell_preserves_empty_values_and_rejects_older_versions_before_mutation"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # FSEvents (via `notify::RecommendedWatcher`) does not deliver events in the Darwin sandbox
+    "--skip"
+    "supervisor::tests::a_watched_change_restarts_only_after_its_rebuild_succeeds"
+    "--skip"
+    "supervisor::tests::sync_watch_signals_without_respawning"
+  ];
+
+  nativeCheckInputs = [
+    cacert
+    cue
+    fish
+    gitMinimal
+    zsh
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    util-linux
+  ];
+
+  preCheck = ''
+    export CUENV_EXECUTABLE="$PWD/target/${stdenv.hostPlatform.rust.rustcTargetSpec}/$cargoBuildType/cuenv"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "";
+    homepage = "https://github.com/cuenv/cuenv";
+    changelog = "https://github.com/cuenv/cuenv/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "cuenv";
+  };
+})
