From: "Liu-bits" <Liu-bits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xtool: 1.24.0 -> 1.27.0
Date: Thu, 31 Dec 2026 15:08:33 +0000
Message-ID: <609858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609858
X-GitHub-Login: Liu-bits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use xtool on WSL for iOS development without a Mac. nixpkgs is still on 1.24.0, and 1.25.1 fixed a credential file permission issue on shared Linux machines, so this update is worth having.

Changelog: https://github.com/xtool-org/xtool/releases/tag/1.27.0

I also added myself as a co-maintainer next to anish and can help keep the package up to date.

Disclosure per the automation/AI policy: an LLM assistant helped prepare this update. The diff was reviewed line by line and the result was built and run before submitting; I am responsible for the change and for keeping the package maintained.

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

`nix build .#xtool` succeeds on x86_64-linux, including the package check phase and version check. `xtool --version` prints `xtool 1.27.0` and `xtool --help` works. The current 1.24.0 package was also built and run before the update. aarch64-linux and darwin were not tested locally.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/609858
base-commit: 333dbbe5c4801814c26aab564f0f4f5c91040650
