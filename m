From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Tue, 12 May 2026 09:28:53 +0000
Message-ID: <519313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260512092853.EEM7E5vt7QMhCnuuZYjOsI0GhwspiDYwxT5vCM1W3y8@z>

## Review stack

This is one of three PRs that go together. Each one is based on `master`, so
every diff in nixpkgs repeats the commits that sit below it:

1. [#566223](https://github.com/NixOS/nixpkgs/pull/566223): fetch the open kernel module sources from NVIDIA, and move `nvidia-modprobe` into `nvidiaPackages`
2. [#519313](https://github.com/NixOS/nixpkgs/pull/519313): move the driver derivation into binaries.nix, and find `nvidia-settings` data via XDG
3. [#570177](https://github.com/NixOS/nixpkgs/pull/570177): build each driver in a scope, and expose the userspace tools without a kernel

This PR is 2 of 3.

This step has no breaking changes of its own; they are in #566223 and #570177.

## Task list

- [x] Move the driver derivation into `binaries.nix` and give the tool files plain arguments
  - [x] Split with help from an LLM

The driver derivation moves from `generic.nix` to `binaries.nix`, and the tool
files take plain arguments instead of the curried `nvidia_x11: sha256: { ... }`
shape. `nvidia-settings` now looks for its application-profile key
documentation in the XDG data directories, and the module keeps linking
`share/nvidia` into the profile.

Disclosure: drafted with assistance from Zed Agent (DeepSeek V4 Pro) and omp
(DeepSeek V4.1 Flash), recorded in the commits as `Assisted-by:` trailers.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking. The `nvidia-settings` entry is in `doc/release-notes`.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/519313
base-commit: e81fbda5611f2dd060786e13fd2d4d782741167c
