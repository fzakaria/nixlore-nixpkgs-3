From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] verus: init at 0.2026.12.20.7c69201
Date: Mon, 30 Nov 2026 18:24:43 +0000
Message-ID: <595697.patch.b50bb07ef56e@nixpkgs.nixlore.dev>
In-Reply-To: <595697@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697/commits/b50bb07ef56e9d5652bac4b3d83b40a67aee9873
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ve/verus/package.nix    | 237 +++++++++++++++++++++++++++
 pkgs/by-name/ve/verus/update-pins.sh |  23 +++
 2 files changed, 260 insertions(+)
 create mode 100644 pkgs/by-name/ve/verus/package.nix
 create mode 100755 pkgs/by-name/ve/verus/update-pins.sh

diff --git a/pkgs/by-name/ve/verus/package.nix b/pkgs/by-name/ve/verus/package.nix
new file mode 100644
index 000000000000..76437f46964f
--- /dev/null
+++ b/pkgs/by-name/ve/verus/package.nix
@@ -0,0 +1,237 @@
+{
+  lib,
+  stdenv,
+  rustPackages_1_100,
+  _experimental-update-script-combinators,
+  cvc5,
+  fetchFromGitHub,
+  fetchpatch2,
+  makeBinaryWrapper,
+  gitMinimal,
+  pkg-config,
+  nix-update-script,
+  singular,
+  verusfmt,
+  versionCheckHook,
+  z3,
+  zstd,
+  withSingular ? false,
+}:
+
+let
+  # Verus fails to build with rustc versions other than the one in its rust-toolchain.toml
+  inherit (rustPackages_1_100) rustPlatform rustc;
+
+  # Verus refuses to run with z3 and cvc5 versions other than those in its external_deps.rs
+  z3' = z3.overrideAttrs (prevAttrs: {
+    version = "4.16.0";
+    src = prevAttrs.src.override { hash = "sha256-DnhX3kxggnFmyYwXEPBsBA1rh4oor1oIJR5TMJk/jvc="; };
+  });
+  cvc5' = cvc5.overrideAttrs (prevAttrs: {
+    version = "1.3.4";
+    src = prevAttrs.src.override { hash = "sha256-PZcOArSTyJzyd2DKT8K0aFC4RlVXgTCnkoU0f08KPfY="; };
+    patches = [
+      # Backported from 1.4.0 so cvc5 1.3.4 configures with nixpkgs' CMake
+      # https://github.com/cvc5/cvc5/pull/13015
+      (fetchpatch2 {
+        name = "cmake-4.5.patch";
+        url = "https://github.com/cvc5/cvc5/commit/afabed488b81710676fa81df408989d550779988.diff?full_index=1";
+        hash = "sha256-9Od8Ck4NiJYjt49OrgA9SJskLIRFvpbsVcL8G/zTLlo=";
+      })
+    ];
+  });
+
+  wrapperArgs = [
+    "--set-default"
+    "VERUS_USE_RUSTUP"
+    "0"
+    "--set-default"
+    "VERUSFMT"
+    (lib.getExe verusfmt)
+    "--set-default"
+    "VERUS_CVC5_PATH"
+    (lib.getExe cvc5')
+  ]
+  ++ lib.optionals withSingular [
+    "--set-default"
+    "VERUS_SINGULAR_PATH"
+    (lib.getExe singular)
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "verus";
+  version = "0.2026.12.20.7c69201";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "verus-lang";
+    repo = "verus";
+    tag = "release/${finalAttrs.version}";
+    hash = "sha256-+9O96frU4i1c/uGGzRt50rfxdFTQTNgkSo9SCNy+7qc=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/source";
+
+  cargoHash = "sha256-CGVaksyP3vwOVFGLu0QT1YG7CYLhBKmrusbVXraod6w=";
+
+  patches = [
+    # Let rust_verify_test find the Verus build under cargoCheckHook
+    # https://github.com/verus-lang/verus/pull/3761
+    (fetchpatch2 {
+      name = "rust-verify-test-target-dir.patch";
+      url = "https://github.com/verus-lang/verus/compare/0cb6361dbf38efb4e8d7eb9485bfbe236838dc00...2863ae32bed382a4f7af3f0e6e4fd73b30359c8c.diff?full_index=1";
+      relative = "source";
+      hash = "sha256-de67MqbomPpRoMYpXNduIP9TumOm951ERbh+EglUJgU=";
+    })
+    # Let create-manifest run without git in preBuild
+    # https://github.com/verus-lang/verus/pull/3762
+    (fetchpatch2 {
+      name = "create-manifest-without-git.patch";
+      url = "https://github.com/verus-lang/verus/commit/6f6d585029173f1bb90d77ac8fcf1ce2039b2918.patch?full_index=1";
+      relative = "source";
+      hash = "sha256-nM+mSQmWnsSnB2X9VkYomTmqfeL/YtTPEkCi9xQ2x1U=";
+    })
+    # Let cargo-verus run under cargo-auditable
+    # https://github.com/verus-lang/verus/pull/3765
+    (fetchpatch2 {
+      name = "rustc-workspace-wrapper.patch";
+      url = "https://github.com/verus-lang/verus/commit/a92b1f75161ba7ac4759a019efa1bfa4cb9666fc.patch?full_index=1";
+      relative = "source";
+      hash = "sha256-OO4sdKC8jrbs5lOffHCLdWGOd+fl++frt90eumAau9c=";
+    })
+  ];
+
+  # Stop cargoSetupHook's target rustflags from overriding upstream's
+  # https://github.com/NixOS/nixpkgs/pull/603979
+  postPatch = ''
+    substituteInPlace .cargo/config.toml --replace-fail \
+      'rustflags = [' \
+      "[target.'cfg(all())']
+    rustflags = ["
+  '';
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    rustc.llvm
+    zstd
+  ];
+
+  env = {
+    VARGO_BUILD_VERSION = finalAttrs.version;
+    VARGO_BUILD_SHA = lib.last (lib.splitString "." finalAttrs.version);
+    VARGO_TOOLCHAIN = "${rustc.version}-${stdenv.hostPlatform.rust.rustcTarget}";
+    VERUS_USE_RUSTUP = "0";
+  };
+
+  buildFeatures = lib.optional withSingular "rust_verify/singular";
+
+  cargoBuildFlags = [
+    "--package=rust_verify"
+    "--package=verus"
+    "--package=cargo-verus"
+    "--package=cargo-verus-toolchains"
+  ];
+
+  # Provide toolchain manifest for cargo-verus
+  preBuild = ''
+    cargo run -p cargo-verus-toolchains --bin create-manifest -- \
+      --write-to-dir cargo-verus/toolchain-manifests
+  '';
+
+  # Gather the binaries and vstd in target-verus/release for create-release
+  postBuild = ''
+    mkdir -p target-verus/release
+    cp target-verus/${stdenv.hostPlatform.rust.cargoShortTarget}/release/{rust_verify,verus,cargo-verus,create-release} \
+      target-verus/release/
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    install_name_tool -add_rpath "${rustc.unwrapped}/lib" target-verus/release/rust_verify
+  ''
+  + ''
+    # Verus' .cargo/config.toml expects the solvers in the source root
+    ln -s ${lib.getExe z3'} z3
+    ln -s ${lib.getExe cvc5'} cvc5
+
+    target-verus/release/cargo-verus build --release --manifest-path vstd/Cargo.toml
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    target-verus/release/create-release --output-dir $out/lib/verus
+
+    for program in verus cargo-verus; do
+      makeWrapper $out/lib/verus/$program $out/bin/$program ${lib.escapeShellArgs wrapperArgs}
+    done
+
+    runHook postInstall
+  '';
+
+  cargoTestFlags = [
+    "--package=air"
+    "--package=cargo-verus"
+    "--package=cargo-verus-toolchains"
+    "--package=rust_verify_test"
+  ];
+  # Override the buildFeatures default since rust_verify isn't tested
+  checkFeatures = lib.optional withSingular "rust_verify_test/singular";
+  checkFlags = [
+    # Require network access to fetch vstd
+    "--skip=package_depends_on_vstd_directly_via_git_rev"
+    "--skip=package_depends_on_vstd_directly_via_git_tag"
+    "--skip=package_depends_on_vstd_directly_via_registry"
+  ];
+  # The Singular tests run rust_verify directly and miss wrapperArgs
+  preCheck = lib.optionalString withSingular ''
+    export VERUS_SINGULAR_PATH=${lib.getExe singular}
+  '';
+
+  nativeInstallCheckInputs = [
+    gitMinimal
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # Make sure verus finds vstd and its solvers
+    $out/bin/verus ../examples/guide/getting_started.rs
+    $out/bin/verus -V cvc5 ../examples/assorted_demo.rs
+    ${lib.optionalString withSingular "$out/bin/verus ../examples/integer_ring/integer_ring.rs"}
+
+    # Make sure cargo-verus finds its toolchain manifest and verusfmt
+    cd "$NIX_BUILD_TOP"
+    $out/bin/cargo-verus verus new --bin check-new
+    substituteInPlace check-new/Cargo.toml --replace-fail 'vstd =' '# vstd =' # cargo metadata would fetch vstd
+    $out/bin/cargo-verus verus fmt --check --manifest-path check-new/Cargo.toml
+
+    runHook postInstallCheck
+  '';
+
+  passthru = {
+    cvc5 = cvc5';
+    z3 = z3';
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script {
+        extraArgs = [ "--version-regex=^release/([0-9a-f.]+)$" ];
+      })
+      ./update-pins.sh
+    ];
+  };
+
+  meta = {
+    description = "Verified Rust for low-level systems code";
+    homepage = "https://github.com/verus-lang/verus";
+    changelog = "https://github.com/verus-lang/verus/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anish ];
+    platforms = lib.intersectLists (lib.platforms.linux ++ lib.platforms.darwin) rustc.meta.platforms;
+    mainProgram = "verus";
+  };
+})
diff --git a/pkgs/by-name/ve/verus/update-pins.sh b/pkgs/by-name/ve/verus/update-pins.sh
new file mode 100755
index 000000000000..51efd3b0b005
--- /dev/null
+++ b/pkgs/by-name/ve/verus/update-pins.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p gnused nix nix-update
+
+set -euo pipefail
+
+package=$(dirname "$0")/package.nix
+src=$(nix-build --no-out-link -A verus.src)
+
+channel=$(grep '^channel' "$src/rust-toolchain.toml" | cut -d '"' -f 2)
+IFS=. read -r major minor _ <<<"$channel"
+rust=${major}_$minor
+
+if ! nix-instantiate --eval -A "rustPackages_$rust.rustc.version" >/dev/null; then
+  echo "verus needs rustPackages_$rust, which nixpkgs does not have" >&2
+  exit 1
+fi
+sed -i "s/rustPackages_[0-9]*_[0-9]*/rustPackages_$rust/g" "$package"
+
+for solver in z3 cvc5; do
+  version=$(grep "^pub const ${solver^^}_VERSION" \
+    "$src/source/cargo-verus-toolchains/src/external_deps.rs" | cut -d '"' -f 2)
+  nix-update "verus.$solver" --version "$version" --override-filename "$package"
+done
