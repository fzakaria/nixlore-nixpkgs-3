From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] lean4: 4.35.0 -> 4.37.0, unify with `leanPackages.lean4`
Date: Thu, 12 Nov 2026 23:14:35 +0000
Message-ID: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112231435.14jZTgniNfMIatgko4Ic7rT5wbKtX7Oplm7QRcqShCs@z>

https://lean-lang.org/doc/reference/latest/releases/v4.36.0/#release-v4___36___0
https://lean-lang.org/doc/reference/latest/releases/v4.37.0/#release-v4___37___0

## Update to Lean 4.36.0
- The main change with 4.36.0 re: packaging seems to be `libcadical.a` now being statically linked into `libleanshared.so`. Upstream builds CaDiCaL with `-fvisibility=hidden`; ~I added a patch that serves mostly the same purpose and lets us reuse Nixpkgs' `cadical` without changing how it is built~ the patch is now upstream (https://github.com/leanprover/lean4/pull/17185) and should make it to Lean 4.38.0.

## Update to Lean 4.37.0
- The version of CaDiCaL used got bumped to 3.0.1.
- A version of leangz that can read .olean files produced by this version of Lean is not available as a release on https://github.com/digama0/leangz at the moment (see https://github.com/digama0/leangz/pull/23). I updated to the version used by upstream, tagged [v0.1.22-pre2](https://github.com/Kha/leangz/releases/tag/v0.1.22-pre2) on Kha's fork.

## Unify `leanPackages.lean4` and `lean4`
- I thought this would be better than having two different builds of the Lean 4 toolchain to risk having drift apart. As far as I can tell, the differences between the two builds were:
    -  [This patch](https://github.com/NixOS/nixpkgs/blob/c676d821db8b339e1469a68e22b2bc167c84cf96/pkgs/development/lean-modules/lean4/default.nix#L58). I could not find a situation where removing it introduced a regression. Please correct me if not!
    - [This wrapper tweak](https://github.com/NixOS/nixpkgs/blob/c676d821db8b339e1469a68e22b2bc167c84cf96/pkgs/development/lean-modules/lean4/default.nix#L117). Instead, I opted to symlink the `cadical` and `leantar` binaries where `lean`/`lake` expects to find them (and where upstream [installs them](https://github.com/leanprover/lean4/blob/v4.36.0-rc2/src/CMakeLists.txt#L1194-L1200)). Lean LSP integration works fine for me if I do this (tested lean.nvim, I imagine the VSCode plugin should work too).
- I can confirm that the "mix lake packages from `/nix/store` and `.lake/packages` in a nix development shell" workflow still works. (Or rather, I think it still works.) I found that I had to manually symlink the [nix-built overrides file](https://github.com/NixOS/nixpkgs/blob/07b383c9d5f02bf2406bc98099c6aec83089621e/pkgs/build-support/lake/default.nix#L97) to `.lake/package-overrides.json` to get the environment to pick up "Nix-injected" lake dependencies. (Even before this PR.) Related: https://github.com/leanprover/lean4/issues/13344

## Other changes
- Run the `lean4` CTest-based test suite during its `checkPhase`
- Allow one to build `stage2` or even `stage3` toolchain instead of the default `stage1`. For Lean 4.36 in particular building `stage1` is not enough. I ran into this bug: https://github.com/leanprover/downstream-lean4/pull/161
- Fix an annoying issue with `lean4`'s `cmakeFlags`: it turns out moving to `cmakeBool`/`cmakeFeature` led to some flags not being forwarded to the per-stage builds (may be worth complaining about upstream? https://github.com/leanprover/lean4/blob/eb6cafb7290e8bd5f2937522d8d804f58f02bafc/CMakeLists.txt#L22)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/587419
base-commit: 6ca3e53ddf2deee6c8d8b2b1bf03b7b16b184245
