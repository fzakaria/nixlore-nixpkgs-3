From: "thecharge" <thecharge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prpl: init at 1.0.0-alpha.8.9
Date: Sat, 02 Jan 2027 11:48:33 +0000
Message-ID: <610520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610520
X-GitHub-Login: thecharge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

Adds `prpl` (`1.0.0-alpha.8.9`), the [PRPL](https://prpl.sndv.xyz) programming language compiler and toolchain (`https://github.com/thecharge/prpl-lang`).

- Placed in `pkgs/by-name/pr/prpl/package.nix` using `rustPlatform.buildRustPackage`.
- Uses `fetchFromGitHub` at tag `v1.0.0-alpha.8.9` with verified NAR SHA-256 SRI hash (`sha256-21dawMvfc4YWqXLLno6/or8lN3qu/f4DsVKYHL/HtvI=`).
- Uses `cargoLock.lockFile = ./Cargo.lock` (extracted directly from the `v1.0.0-alpha.8.9` release tag, zero git dependencies) to avoid IFD.
- Builds `crates/prpl-cli` (`prpl` binary) with `cmake`, `perl`, `pkg-config`, `python3` (for vendored `z3-sys` / `native-tls`) and `dontUseCmakeConfigure = true`.
- Enables `versionCheckHook` via `doInstallCheck = true`.

### Validation Note

`nix` is not installed in the authoring environment, so `nix-build -A prpl` was not run locally:
- The `fetchFromGitHub` NAR SHA-256 SRI hash was computed from the upstream GitHub tag archive using a NAR hasher cross-checked bit-for-bit against an existing `nixpkgs` package (`precious` `v1.0.0`).
- Syntax, RFC 166 formatting, `pkgs/by-name` conventions, and `meta` attributes were verified manually; `maintainers` is left empty (`[ ]`) since the upstream author is not yet listed in `maintainers/maintainer-list.nix`.
- Please rely on OfBorg / Hydra CI for build verification, and I will promptly address any review feedback.

### Things done

- Built on platform(s): not built locally (no `nix` available in authoring environment; relying on CI)
- Follows `pkgs/by-name` conventions and RFC 166 formatting
- Has `versionCheckHook` enabled (`doInstallCheck = true`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610520
base-commit: a029470b106c6aa012c7d64f41fd4951e9e7e37b
