From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] base16-schemes: 0-unstable-2026-01-15 -> 0-unstable-2026-11-30
Date: Tue, 29 Dec 2026 22:33:13 +0000
Message-ID: <609179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609179
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229223313.wUWfA2H7tlFZxY4qPqD6Oz1PEIYDAiZhiYCEHEl8K5U@z>

[See the changes upstream](https://github.com/tinted-theming/schemes/compare/43dd14f6466a782bd57419fdfb5f398c74d6ac53...6f92e2d42f1ecff784a7a7b2e1dc9da00a97b8b6)

Other than a version bump, other things this PR introduces are as follows:
- Enables `__structuredAttrs` -- I do understand this package is grandfathered in and doesn't necessarily need this change, however, I thought it'd be nice to opt-in to this since this is becoming the standard in nixpkgs.
- Uses `stdenvNoCC` instead of `stdenv` since no compiler toolchain is required for this package.
- Skips `configurePhase` and `buildPhase` (which are unused for this package), as well as `fixupPhase` to avoid needlessly scanning several hundred YAML files.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/609179
base-commit: 684559bdf1ea40a6cac9e0d416984657601cc6b6
