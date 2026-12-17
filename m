From: "shadow-x78" <shadow-x78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] orbiscreen: init at 0.53.4
Date: Thu, 17 Dec 2026 20:43:15 +0000
Message-ID: <603919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603919
X-GitHub-Login: shadow-x78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217204315.yMjHqSpeXIJ8F_VIUydaN9KELM0tPS-wuSYHWrRcNFY@z>

## Description of changes

Adds Orbiscreen 0.53.4, a Linux host application that turns Android devices into secondary displays. It provides a Qt 6 GUI, a Rust daemon, GStreamer encoding, and EVDI/KWin/X11 capture backends.

### Review follow-up

- Removed the duplicated `Cargo.lock`; the derivation now uses `cargoHash` instead.
- Added `shadow-x78` to `maintainers/maintainer-list.nix` in a separate first commit (`maintainers: add shadow-x78`) and referenced them in `meta.maintainers`.
- Noted why `doCheck = false`: the test suite requires live DRM/EVDI/uinput/display and socket resources unavailable in the build sandbox; upstream CI runs the tests.
- Switched to `buildRustPackage (finalAttrs: { ... })`, narrowed `lib` references in `meta`, and updated to v0.53.4.
- Restored the default PR template below.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. Disclosure: the packaging changes and review updates were prepared with AI tooling assistance; the contributor reviewed the changes and takes responsibility for this submission.
- Built on platform:
  - [x] x86_64-linux (evaluated and cargo dependencies verified in Nix; CI builds the package)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/603919
base-commit: 5bc09b9252463ac0b9195e3f841f3cd4588585ab
