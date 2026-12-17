From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cargoSetupHook: bridge PKG_CONFIG*_FOR_BUILD to HOST_PKG_CONFIG*
Date: Thu, 17 Dec 2026 00:18:32 +0000
Message-ID: <603459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603459
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

When cross-compiling Rust crates whose `[build-dependencies]` or proc-macros link system C libraries through the `pkg-config` crate (for example `onig_sys` via `syntect`), `pkg-config-wrapper` exports `PKG_CONFIG_FOR_BUILD` and `PKG_CONFIG_PATH_FOR_BUILD` for build-platform dependencies declared in `depsBuildBuild`.

The Rust `pkg-config` crate does not read `PKG_CONFIG*_FOR_BUILD`; it reads `HOST_PKG_CONFIG` and `HOST_PKG_CONFIG_PATH` instead. Without those variables bridged, build scripts either fail to locate build-platform `.pc` files or resolve host-platform libraries from `PKG_CONFIG_PATH` and fail at link time.

This change adds `cargoSetupPkgConfig` to `cargoSetupHook`:
- Exports `HOST_PKG_CONFIG="$PKG_CONFIG_FOR_BUILD"` when `PKG_CONFIG_FOR_BUILD` is set and `HOST_PKG_CONFIG` is unset.
- Exports `HOST_PKG_CONFIG_PATH="$PKG_CONFIG_PATH_FOR_BUILD"` when `PKG_CONFIG_PATH_FOR_BUILD` is set and `HOST_PKG_CONFIG_PATH` is unset.
- Defaults `PKG_CONFIG_ALLOW_CROSS=1` when cross-compiling (`stdenv.hostPlatform.config != stdenv.targetPlatform.config`).

Because `cargoSetupHook` is used by both `buildRustPackage` and custom Cargo-invoking derivations (such as N-API / Bun / Meson builds), bridging in `cargoSetupHook` fixes cross-compilation without altering `pkg-config-wrapper` or triggering a mass rebuild.

## Verification

- Built `rustPlatform.cargoSetupHook` and `pkgsCross.aarch64-multiplatform.buildPackages.rustPlatform.cargoSetupHook` locally and verified the generated `nix-support/setup-hook`.
- Confirmed `PKG_CONFIG_ALLOW_CROSS` is only emitted in cross hooks and `HOST_PKG_CONFIG*` bridging preserves any explicit user overrides.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603459
base-commit: c422587e9b95d871ab9f8cbf1909d704b945f0e4
