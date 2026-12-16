From: "zehuajun" <zehuajun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linglong-store: init at 3.7.0
Date: Wed, 16 Dec 2026 23:36:13 +0000
Message-ID: <603450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603450
X-GitHub-Login: zehuajun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216233613.Xh0PC06KiOY1RimJa8gIgX4WNMlTuX5ySi-nispxh7Q@z>

## Description

Adds the Linyaps Store Community Edition (Flutter), a desktop application store for installing and managing Linyaps packages.

- Built with `flutter350.buildFlutterApplication`
- Replaces the hardcoded `/usr/bin/ll-cli` path in the privileged helper with `ll-cli` from the `linyaps` package
- Installs desktop entry and icon, and wraps the binary with `linyaps` available in `PATH`

Note that using this application requires `services.linyaps` to be enabled in the system configuration.

## AI assistance disclosure

AI tooling (WorkBuddy, DeepSeek-V4.1-Flash) was used to draft code and pull requests; all such drafts were reviewed and modified by humans. I have reviewed the changes and take responsibility for the contribution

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
GitHub: https://github.com/NixOS/nixpkgs/pull/603450
base-commit: ad0dbcd5901b0be3e730e4507721aef010908859
