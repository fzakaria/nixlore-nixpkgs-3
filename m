From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/37] temporal_capi: fix installCheckPhase for cross and static builds
Date: Fri, 25 Dec 2026 15:54:24 +0000
Message-ID: <607269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607269
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225155424.oMucXuS5JFw32ErRIEl_WjsimEdUnKE_gCeMJSWQiIQ@z>

`temporal_capi`'s `installCheckPhase` currently fails on cross and static builds for three reasons:

1. It invokes bare `pkg-config`, `cc`, and `c++`, which are not present under cross toolchains (`pkg-config: command not found`).
2. It passes the combined `--cflags --libs` output before `simple.c` / `simple.cpp`, causing static linking to fail with `undefined reference to temporal_rs_PlainDate_...`.
3. `doInstallCheck = true` unconditionally tries to execute compiled host binaries even when the build platform cannot execute host binaries.

This change:
- Gates `doInstallCheck` on `stdenv.buildPlatform.canExecute stdenv.hostPlatform`.
- Uses `"$PKG_CONFIG"`, `"$CC"`, and `"$CXX"`.
- Splits `CFLAGS` and `LIBS` so `$LIBS` is passed after the source file.

Fixes #584793

Verification:
- Built `pkgsCross.musl64.pkgsStatic.temporal_capi` from source; both `c_test` and `cpp_test` compiled, linked, and passed in `installCheckPhase`.
- Built native `temporal_capi` from source; both `c_test` and `cpp_test` passed in `installCheckPhase`.
- Confirmed `pkgsCross.aarch64-multiplatform-musl.pkgsStatic.temporal_capi.doInstallCheck` evaluates to `false`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/607269
base-commit: 25a2789b583b285ec8d466e7627b4f17bca2280c
