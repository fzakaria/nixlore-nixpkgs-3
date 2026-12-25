From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] skawarePackages: use prefixed pkg-config when cross-compiling
Date: Fri, 25 Dec 2026 15:54:26 +0000
Message-ID: <607270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607270
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225155426.2O5fSVhlDBYA-cDxig5ggVm1QP63BnA5FX58zME_kVA@z>

Cross-compiling `skawarePackages` (for example `pkgsCross.musl64.pkgsStatic.skawarePackages.s6`) fails because:

1. `build-skaware-package.nix` hardcodes `--with-pkgconfig=pkg-config`, so `configurePhase` fails with `pkg-config: command not found`.
2. `execline/default.nix` invokes bare `pkg-config` in `postInstall` when compiling `execlineb-wrapper.c`.

Use `${stdenv.cc.targetPrefix}pkg-config` in both places. Since `stdenv.cc.targetPrefix` is empty on native builds, native derivations are completely unchanged.

Verification:
- Confirmed native `drvPath` is identical (0 native rebuilds) across `skalibs`, `execline`, `s6`, `s6-rc`, `s6-dns`, `s6-networking`, and `s6-linux-init`.
- Built `pkgsCross.musl64.pkgsStatic.skawarePackages.s6` and `pkgsCross.musl64.pkgsStatic.skawarePackages.s6-rc` from source.
- Built `pkgsCross.aarch64-multiplatform-musl.pkgsStatic.skawarePackages.s6` from source.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/607270
base-commit: fb8badbbab4f499b214e2d27b6712324c2e1580c
