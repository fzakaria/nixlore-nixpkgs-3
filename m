From: "raumfisch" <raumfisch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_postgresPackages.timescaledb:_dont_leak_build_host_?= =?utf-8?q?kernel_version_inp=E2=80=A6?=
Date: Tue, 22 Dec 2026 09:47:25 +0000
Message-ID: <605934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605934
X-GitHub-Login: raumfisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222094725.Tkmhj0HgMoR8kuL_PRb079TeHk3-0Vbfh5aaVk0UMKQ@z>

## Problem:

CMake automatically sets `CMAKE_SYSTEM_VERSION` to `uname -r` of the build host, and timescaledb then writes it into `config.h` as `BUILD_OS_VERSION`.

The kernel version of the build machine therefore ends up in `timescaledb-<version>.so`, and the output differs between machines.

## Solution:

I am setting the variable to an empty string, with `lib.cmakeFeature "CMAKE_SYSTEM_VERSION" ""`

The value is only used in the telemetry report, which is off by default in nixpkgs and would also only refer to the build machines system version.

## Reproduce:

    NIXPKGS_ALLOW_UNFREE=1 nix-build -A postgresql17Packages.timescaledb
    NIXPKGS_ALLOW_UNFREE=1 nix-build -A postgresql17Packages.timescaledb --check --option impersonate-linux-26 true

On master the second command fails with "may not be deterministic". With this change it succeeds.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605934
base-commit: 9927fa2a0e7b885e5069efdae731a75fcc48c546
