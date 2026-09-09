From: "telometto" <telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustdesk-flutter: enable DRM capture on Linux, libdrmtap: init at 0.6.1
Date: Wed, 09 Sep 2026 20:40:55 +0000
Message-ID: <561724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561724
X-GitHub-Login: telometto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260909204055.ikmALXW7p1RLDIK1hlTr_LDcpoxn_WJcBNEEWQxw3VA@z>

PR has been altered as requested in https://github.com/NixOS/nixpkgs/pull/561724#issuecomment-6317179325

Adds the ~~`rustdesk-flutter-nightly`~~ `rustdesk-flutter-unattended-wayland` and `libdrmtap` dep ~~using a pinned snapshot from upstream's unreleased~~ DRM capture and display-wake features for unattended Wayland access.

- Renamed to `rustdesk-flutter-unattended-wayland`
- Adds RustDesk 1.5.0 enabling upstream's `drm` and `drm-wake` features for unattended Wayland access along with its `libdrmtap` dependency
- This variant inherits the stable `rustdesk-flutter` source, Cargo dependencies, Flutter SDK, and Dart lockfiles
- The overrides cover the DRM features, NixOS library paths, session wrapper, runtime tools, `extended_text` version alignment, and package checks
- The stable package is unchanged relative to the PR base.
- `libdrmtap` is pinned to 0.5.8 (`95d4d74549631aa5c39461300acfd2e106583cc9`), matching `LIBDRMTAP_SHA_PINNED` in RustDesk 1.5.0's `build.py`
  - The library's privileged helper is disabled because RustDesk loads the library in its own service
- The original nightly snapshot and its duplicate Dart dependency files have been removed, and it now follows upstream's `rustdesk-unattended-wayland` naming scheme

Unattended remote access on Wayland has been a showstopper (at least for me), so providing this snapshot lets NixOS users test the functionality and maybe help upstream to identify bugs without replacing the existing stable `rustdesk-flutter` package.

Upstream sources:
- ~~[RustDesk snapshot](https://github.com/rustdesk/rustdesk/tree/22b1ed169aa473b320e338c546f1f7b9a511f23f)~~
- ~~[Changes since 1.4.9](https://github.com/rustdesk/rustdesk/compare/1.4.9...22b1ed169aa473b320e338c546f1f7b9a511f23f)~~
- ~~[libdrmtap](https://github.com/rustdesk-org/libdrmtap/tree/5da68a3a368db569716d0d0f11cefacbb11b2290)~~
- [RustDesk 1.5.5](https://github.com/rustdesk/rustdesk/releases/tag/1.5.5)
- [RustDesk 1.5.5 (build configuration)](https://github.com/rustdesk/rustdesk/blob/1.5.5/build.py)
- [libdrmtap 0.6.1](https://github.com/rustdesk-org/libdrmtap/tree/12600215d37ae66417a8dcef1e56c01ccf2933ac) pin

Testing:
- Built the packages on x86_64: passed
- RustDesk's package version test: passed
- nixpkgs-review: see below
- Maintainer registry validation: passed (`nix-build lib/tests/maintainers.nix --no-out-link`)
- Manual testing on KDE Plasma 6 (Wayland; AMD RX6800):
  - Tested (and working): launching the GUI, elevate settings, greeter login after reboot, lock-screen, display-wake
  - Untested: session transition

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --additional-package libdrmtap --additional-package rustdesk-flutter-nightly.tests.version --additional-package rustdesk-flutter-nightly`
Commit: `86fb8aca9dcd694480c58b087dc73f8b1ed5d38b`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libdrmtap
- rustdesk-flutter-nightly
- rustdesk-flutter-nightly.tests.version

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/561724
base-commit: 3e8d26d9ef428ebc2c068f3ee8f25ff3b96689f1
