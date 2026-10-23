From: "rpqt" <rpqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jayjay: init at 0.3.20
Date: Fri, 23 Oct 2026 20:09:06 +0000
Message-ID: <578021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578021
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023200906.2o0GQNDVAKSe7-Rb-5cg7y21iWUH5tRtQhVA-BjkUyk@z>

Adds [jayjay](https://jayjay.hewig.dev/), a GUI for the Jujutsu VCS.

This only enables the Linux client based on GPUI. The macOS app (Swift UI) is not yet enabled as I have no way to test it.

A raw `jayjay` call fails on Linux because it tries to launch the macOS app, but this will be fixed in the next release. It should still be the main program because it also provides `jj tool` integration. The GUI has to be launched with `jayjay-gpui` (or the desktop entry).

Assisted-by: nix-init
Assisted-by: Claude Code (Claude Opus 5.5)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578021
base-commit: 3ab129283e638c8cfca26ac13d4fc00b24724a1b
