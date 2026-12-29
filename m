From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mopsa: 1.1 -> 1.2-unstable-2026-10-02
Date: Tue, 29 Dec 2026 22:27:39 +0000
Message-ID: <609176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609176
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229222739.SmK_pCThTC3im4vTunktVknaVqv-sUYGwsgMDLuN2Ws@z>

diff: https://gitlab.com/mopsa/mopsa-analyzer/-/compare/v1.1...f168a9c025738d4940cfb6a281dde258c871da73

hello! im trying to remove llvm 19 from nixpkgs in advance of the 27.05 release, as a matter of sustainability for llvm maintenance. mopsa is one of the few remaining users in-tree, and it seems that it needs to be updated in order to get support for a newer llvm release (upstream main supports up to clang 22). this is my attempt at doing so. i tried to update to the v1.2 tag, but unfortunately it does not seem to build with the latest dune, and it didn't seem like cherry-picking the patches to fix the build was straightforward, so i updated to the latest commit instead. i apologize if any of this is the wrong approach; im not very familiar with our ocaml packaging. please feel free to leave review comments, push to this branch, or make a separate pr and im happy to accommodate. thanks!

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (tested basic analysis examples from the user guide)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/609176
base-commit: 23afa85221fd2c944a91200b88255258707fceed
