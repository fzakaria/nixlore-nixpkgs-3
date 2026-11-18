From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsrs: init at 7.1.0
Date: Wed, 18 Nov 2026 05:38:07 +0000
Message-ID: <589760.patch.747a6dcc1589@nixpkgs.nixlore.dev>
In-Reply-To: <589760@nixpkgs.nixlore.dev>
References: <589760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589760/commits/747a6dcc15894517e3037e4a1f6f6e3457fa1712
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ts/tsrs/package.nix      | 124 ++++++++++++++++++++++++++
 pkgs/by-name/ts/tsrs/update-ts-ref.sh |  15 ++++
 2 files changed, 139 insertions(+)
 create mode 100644 pkgs/by-name/ts/tsrs/package.nix
 create mode 100755 pkgs/by-name/ts/tsrs/update-ts-ref.sh

diff --git a/pkgs/by-name/ts/tsrs/package.nix b/pkgs/by-name/ts/tsrs/package.nix
new file mode 100644
index 000000000000..487feafc00fc
--- /dev/null
+++ b/pkgs/by-name/ts/tsrs/package.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  rustPackages_1_100,
+  aws-lc,
+  cmake,
+  fetchFromGitHub,
+  gitMinimal,
+  makeBinaryWrapper,
+  nodejs,
+  oxlint,
+  pkg-config,
+  runCommand,
+  versionCheckHook,
+  nix-update-script,
+  _experimental-update-script-combinators,
+}:
+
+rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tsrs";
+  version = "7.1.0";
+
+  src = fetchFromGitHub {
+    owner = "oxc-project";
+    repo = "tsrs";
+    tag = "v${finalAttrs.version}";
+    leaveDotGit = true;
+    # record the commit for postPatch
+    postFetch = ''
+      git -C "$out" rev-parse HEAD > "$out/COMMIT"
+      rm -rf "$out/.git"
+    '';
+    hash = "sha256-wkPGKyRJfdUsx5k70uozY+YKbnnNUZ14iWhPePrP1K0=";
+  };
+
+  # Upstream embeds the source commit from .cargo_vcs_info.json
+  postPatch = ''
+    printf '{"git":{"sha1":"%s"},"path_in_vcs":"crates/tsrs_incremental"}\n' "$(<COMMIT)" \
+      > crates/tsrs_incremental/.cargo_vcs_info.json
+  '';
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-a20hsbrDYr1xQGJqyuBI1wsO3RDdjcEpT+kNnb3+69M=";
+  cargoBuildFlags = [
+    "--package"
+    "tsrs_cli"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    makeBinaryWrapper
+    pkg-config
+  ];
+  dontUseCmakeConfigure = true;
+
+  buildInputs = [ aws-lc ];
+
+  nativeCheckInputs = [
+    # for tsrs_incremental's build identity tests
+    gitMinimal
+    # for tsrs_lint's tests
+    nodejs
+  ];
+
+  preCheck = ''
+    ln -s ${finalAttrs.passthru.tsRef} ts-ref
+  '';
+
+  checkFlags = [
+    # need ts-ref's npm dependencies
+    "--skip=api_contentmapper::node_api_transforms_content_mapped_files"
+    "--skip=node_roundtrip::pinned_node_clients_round_trip"
+    # timing-sensitive
+    "--skip=checker::lease_tests::async_two_waits_in_one_request_each_get_the_full_grace_period"
+    "--skip=reentrancy::sequential_acquisitions_do_not_inherit_a_previous_wait"
+    "--skip=watch_macos::an_idle_watch_does_not_wake_up"
+    "--skip=write_settling::write_settling"
+  ];
+
+  # upstream's wrapper for `tsrs --lint` but without requiring node
+  postInstall = ''
+    makeWrapper $out/bin/tsrs $out/bin/tsrs-lint --add-flags --lint
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    # commit from [workspace.metadata.typescript] in Cargo.toml
+    tsRef = fetchFromGitHub {
+      owner = "microsoft";
+      repo = "TypeScript";
+      rev = "715a8bf8d11b6ffac48be74167ea8caefa09e7a7";
+      sparseCheckout = [ "tsc/testdata" ];
+      hash = "sha256-v4eCVChfPb3nr3nlJYAEX0sjo4OhecNGnVjXB6BL+bI=";
+    };
+
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script { extraArgs = [ "--version=stable" ]; })
+      ./update-ts-ref.sh
+    ];
+
+    tests.oxlint = runCommand "tsrs-oxlint" { nativeBuildInputs = [ oxlint ]; } ''
+      echo '{ "compilerOptions": { "strict": true }, "include": ["src"] }' > tsconfig.json
+      mkdir src
+      echo 'async function load() {} export function start() { load(); }' > src/a.ts
+
+      OXLINT_TSGOLINT_PATH=${lib.getExe' finalAttrs.finalPackage "tsrs-lint"} \
+        oxlint -A all -D typescript/no-floating-promises --type-aware -f unix src > lint.log || true
+      grep -F 'typescript(no-floating-promises)' lint.log
+
+      touch $out
+    '';
+  };
+
+  meta = {
+    description = "Rust port of the TypeScript 7 type checker";
+    homepage = "https://github.com/oxc-project/tsrs";
+    changelog = "https://github.com/oxc-project/tsrs/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ anish ];
+    mainProgram = "tsrs";
+  };
+})
diff --git a/pkgs/by-name/ts/tsrs/update-ts-ref.sh b/pkgs/by-name/ts/tsrs/update-ts-ref.sh
new file mode 100755
index 000000000000..8081ecc681da
--- /dev/null
+++ b/pkgs/by-name/ts/tsrs/update-ts-ref.sh
@@ -0,0 +1,15 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts
+
+set -euo pipefail
+
+commit=$(nix-instantiate --eval --raw -E '
+  (builtins.fromTOML (builtins.readFile "${(import ./. { }).tsrs.src}/Cargo.toml"))
+    .workspace.metadata.typescript.commit
+')
+
+if [[ $commit == $(nix-instantiate --eval --raw -A tsrs.tsRef.rev) ]]; then
+  exit 0
+fi
+
+update-source-version tsrs --ignore-same-version --source-key=tsRef --rev="$commit"
