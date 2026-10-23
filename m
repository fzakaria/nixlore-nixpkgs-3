From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] julia: devendor network stack dependencies for 1.12+
Date: Fri, 23 Oct 2026 11:07:16 +0000
Message-ID: <577762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577762
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023110716._pqfxHJEqMEXE_qhTPDIH2r8Zj6-cTRsVj6QLmXR2o8@z>

Follow up from https://github.com/NixOS/nixpkgs/issues/570550#issuecomment-6222911158, it devendors OpenSSL and other networking dependencies (git, ssh etc) with nixpkgs versions. Affected 1.12 (`1.12.7`) and 1.13 (`1.13.4`) versions built and passed their full test suites on `x86_64-linux`, with clean-env verification of JLL loading, `RUNPATH` entries, `LibGit2` init/commit/clone, `lld`, `dsymutil`, and `zstd`/`zstdmt` (1.13). Requires proper testing on Darwin.

Julia >= 1.12 swapped its vendored TLS stack from mbedtls to OpenSSL, enabling devendoring of OpenSSL, curl, libgit2, libssh2, nghttp2, and zlib (and zstd for >= 1.13) via upstream `USE_SYSTEM_*` make flags.

Key changes:

- enable `USE_SYSTEM_{OPENSSL,LIBSSH2,NGHTTP2,CURL,LIBGIT2,ZLIB}=1` on 1.12+ and `USE_SYSTEM_ZSTD=1` on 1.13+
- patch `stdlib/LibGit2_jll/src/LibGit2_jll.jl` in `postPatch` to match nixpkgs' `lib.versions.majorMinor libgit2.version` (with grep guards so upstream format changes fail loudly), paired with an offline `LibGit2` functional smoke test in `postInstallCheck` to catch ABI breaks across minor bumps
- in `postInstall`, use `ln -sf` for `cert.pem` on 1.12+ where `USE_SYSTEM_LIBGIT2=1` skips staging the vendored copy
- gate the `deps/curl.mk` perl shebang substitution in `postPatch` to < 1.12 (matching the dropped `deps/openssl.mk` patch)
- set `LD_LIBRARY_PATH` on Linux and `DYLD_FALLBACK_LIBRARY_PATH` on Darwin to `networkStackLibs` for `base/Makefile`'s `libwhich` bare `dlopen` lookups, and unset it in both `preFixup` and `preInstallCheck` so `fixupPhase` and checks run with a clean dynamic linker environment
- add deduplicated rpaths in `postFixup`: `networkStackLibs` on `libjulia-internal` (resolving the versioned symlink via `realpath` on Darwin and guarding `install_name_tool -add_rpath` with prefixed `otool`), and `compressionLibs` (`zlib`, plus `zstd` on 1.13+) on ELF `libjulia-codegen`, `libLLVM`, `libexec/julia/lld`, and `libexec/julia/dsymutil`
- skip upstream stdlib JLL stub tests asserting exact BinaryBuilder pinned version numbers, verified instead via `postInstallCheck` smoke tests (including `LibGit2` init/commit/clone and `zstd`/`zstdmt` CLIs on 1.13+); also enable `doInstallCheck` on Darwin for 1.12+ to run `postInstallCheck` while keeping `runtests.jl` gated to Linux
- keep `preFixup` unchanged and attach `postInstallCheck` conditionally on `useSystemNetworkStack` so `julia_110` and `julia_111` derivation hashes stay identical
- drop `patches/1.13/0001-llvm-zlib-rpath.patch`, which is only needed with the vendored libraries (`patches/1.12/0001-zlib-rpath.patch` might be dropped too, but requires testing on Darwin)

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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577762
base-commit: 0adb31eb5bb6fd88388a0d81c2fde49a9440579d
