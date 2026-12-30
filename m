From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] julia_113: fix aarch64-linux build
Date: Wed, 30 Dec 2026 15:46:28 +0000
Message-ID: <609479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609479
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230154628.-XA_FW_laV-vavR3ozDiM2p6_k1NdSi4V5cQh25nEgk@z>

Fixes the `julia_113` build failure on `aarch64-linux` where linking `libLLVM.so.20.1jl` fails with undefined references to GCC's AArch64 outline-atomics helpers (`__aarch64_ldadd4_acq_rel`, `__aarch64_swp1_acq_rel`, `__aarch64_cas4_acq_rel`, etc.).

### Root cause

When `JuliaLang/julia#61652` was backported to `release-1.13`, `deps/csl.mk` started creating a plain symlink `usr/lib/julia/libgcc_s.so -> libgcc_s.so.1`. Because `deps/llvm.mk` passes `-L$(build_shlibdir)`, this symlink shadowed GCC's real `libgcc_s.so` linker script (`GROUP ( libgcc_s.so.1 -lgcc )`), so static `libgcc.a` was no longer pulled in when linking shared libraries.

Upstream fixed this in https://github.com/JuliaLang/julia/pull/61948 (resolving https://github.com/JuliaLang/julia/issues/61824), but it was not backported to `release-1.13`.

This PR fetches only the `USE_BINARYBUILDER_CSL=0` hunk (`includes = [ "deps/csl.mk" ]; hunks = [ 1 ];`) because hunk 2 updates the BinaryBuilder branch and conflicts with `JuliaLang/julia#63085` on `release-1.13`.

### Verification done so far

- `nixfmt --check pkgs/development/compilers/julia/default.nix`
- Dry-run applied the fetched patch cleanly against `v1.13.4`'s `deps/csl.mk`
- Evaluated `julia_113` on `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin`
- Verified `julia_112` `.drv` hashes are unchanged vs `master`
- Testing `aarch64-linux` build via `nixpkgs-review-gha` before marking ready for review

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/609479
base-commit: d03620059790458378de27cb3a0330e0edc74fcd
