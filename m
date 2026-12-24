From: "swsammy" <swsammy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixVersions.git: version-gate libgit2_2 override
Date: Thu, 24 Dec 2026 05:55:49 +0000
Message-ID: <606791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606791
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224055549.18wxwdBuWzQ06l_xeWvfpDrCqk8JMhHySsU7YgBB9yE@z>

Resolves #606560

## Problem

#605333 unconditionally overrode `libgit2 = pkgs.libgit2_2` on `nixVersions.nixComponents_git`. Packages like `devenv` that reuse `nixVersions.nixComponents_git` with an older source and version (`version = "2.35"`) inherited `libgit2` 2.0.0, causing `nix-fetchers` 2.35 to fail compiling `git-utils.cc` (`git_indexer_new` mismatch and removed `GIT_STATUS_*` / `git_status_foreach_ext` symbols). With the gate, `version = "2.35"` resolves to `pkgs.libgit2` (1.9.7), while `nixVersions.git` (`2.37pre20261220_2984107c`) keeps `pkgs.libgit2_2` (2.0.0).

## Change

Gate `nixComponents_git`'s `libgit2` override in `pkgs/tools/package-management/nix/default.nix` on `lib.versionAtLeast finalScope.version "2.37pre20261220"`, falling back to `pkgs.libgit2` for older versions (matching the existing `2.37pre20261220` gates in `pkgs/tools/package-management/nix/modular/src/`).

## Scope

- Affects only `nixVersions.nixComponents_git` overridden to `< 2.37pre20261220` (`devenv`).
- No derivation changes for `nixVersions.{nix_2_34,nix_2_35,nix_2_36,git}`, `libgit2`, `libgit2_2`, `libgit2_2.tests.*`, or `pkgsCross.aarch64-multiplatform.nixVersions.git`.
- Does not touch `devenv` or the unrelated `nixd` LLVM 23 build failure on `master`.

## Verification

Tested on tree `6483b1c8061c2f0fe3ac060e028c78d2097d2df1` (`f3123ddf2baf4ec99ef57404c75be1a0472aa5e4`, commit-message-only amend over `3e867fc5a8de`):

- `nixfmt --check pkgs/tools/package-management/nix/default.nix` passed on `f3123ddf2baf`.
- Confirmed identical `.drv` hashes for `nixVersions.{nix_2_34,nix_2_35,nix_2_36,git}`, `libgit2`, `libgit2_2`, `libgit2_2.tests.*`, and `pkgsCross.aarch64-multiplatform.nixVersions.git` on `x86_64-linux`, plus `nixVersions.git` invariance and `devenv`'s `nix-fetchers-2.35` -> `libgit2-1.9.7` resolution on `aarch64-linux` and `aarch64-darwin`.
- On `x86_64-linux`, `devenv`'s `nix-fetchers-2.35` builds cleanly, `devenv.override { nixd = emptyDirectory; }` passed 281/281 `cargo-nextest` tests (1 skipped per `checkFlags`), and `devenv version` printed `devenv 2.4.0 (x86_64-linux)`.

Assisted-by: Antigravity (Gemini 4 Neon)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606791
base-commit: 2ea320707c4a14a7b49c01a6a77c77ff9f2af1a9
