From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgsMusl, pkgsStatic: preserve compiler and linker selection on Linux
Date: Sun, 20 Dec 2026 00:58:58 +0000
Message-ID: <604876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604876
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to `pkgsMusl` or `pkgsStatic` on Linux currently discards the selected compiler and linker, silently falling back to GCC and BFD

Basically, I'm keeping the compiler and linker from `stdenv.hostPlatform` instead of copying the whole platform, so nixpkgs can still figure out the remaining settings for musl without carrying over glibc-specific ones

Some `pkgsMusl` and `pkgsStatic` builds may now fail if they previously only worked because tthey silently fell back to GCC

This also fixes `pkgsMusl` retaining glibc when the build and host platforms are explicitly set to the same system

| Package set | Before | After |
| --- | --- | --- |
| `pkgsLLVM.pkgsMusl` | GCC + BFD | Clang + LLD |
| `pkgsLLVM.pkgsStatic` | GCC + BFD | Clang + LLD |
| `pkgsCross.gnu64.pkgsMusl` on x86_64-linux | glibc | musl |

### Testing

I built and ran static and dynamic variants of `hello` and `libdeflate` with Clang on x86_64-linux and cross-compiled them for aarch64-linux

I also bootstrapped LLVM and Clang on musl, verified C and C++ compilation and evaluated 21 different toolchain configurations

Both regression tests fail before this change and pass afterwards, along with `tests.lib-tests` and `tests.top-level`

Fixes #434755

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604876
base-commit: 327de100c2ffecd104e3000383d81206763f52f5
