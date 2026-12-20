From: "Reylak-dev" <Reylak-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xash3d-fwgs: 0-unstable-2026-04-03 -> 0-unstable-2026-12-19
Date: Sun, 20 Dec 2026 15:56:29 +0000
Message-ID: <605102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605102
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220155629.tYFyO94kqqfmv8k_yj79LAJ2LcXRV7jJN2IMLU7c3lc@z>

i decided to update this package because i've been trying to install it and play some goldsrc mods, but i found that there was an error with the sdk.

Changes made:
- hlsdk-portable: updated to the latest commit on the repo, only with that the building has fixed
- hlsdk-portable: added myself as maintainer
- xash3d-fwgs: updated to 0-unstable-2026-12-19
- xash3d-fwgs: in 64-Bits architectures is necessary the hlsdk-portable iirc, so i decided to change the default value to "stdenv.buildPlatform.is64bit"
- xash3d-fwgs: in src, the derivation was fetching the submodules in postCheckout, i used fetchSubmodules = true instead
- xash3d-fwgs: added myself as maintainer

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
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
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605102
base-commit: 39e990560c8a44dca9d3e07a0e6f9aee42c83265
