From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tauon: 14.0.0 -> 15.2.0, python3Packages.janome: init at 0.5.2
Date: Thu, 10 Dec 2026 17:48:11 +0000
Message-ID: <600440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600440
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210174811.jgFOxXr2txnM2arhSpjdJVohmhhn0_8HDRO2Nmj0OOI@z>

Commits: https://github.com/Taiko2k/Tauon/compare/v14.0.0...v15.1.1
Includes v15, v15.1, and v15.1.1 releases:

- https://github.com/Taiko2k/Tauon/releases/tag/v15.0.0
- https://github.com/Taiko2k/Tauon/releases/tag/v15.1.0
- https://github.com/Taiko2k/Tauon/releases/tag/v15.1.1

Also includes packaging of the new optional dep, janome:

- Repo: https://github.com/mocobeta/janome

Which is pure Python and was fairly simple to package.

It was added [to transliterate Japanese lyrics into romaji](https://github.com/Taiko2k/Tauon/pull/2456).
To test, open a song with at least some Japanese lyrics, enable a lyrics API to use, right click and search for lyrics, then choose one of the boxes/buttons other than  "Original" that pops up (at least, with how I have my layout, that's what works).

It seemed worth adding a package customisation toggle to disable the romaji support in tauon, since janome is ~400MB (it embeds the morphological DB). I'm definitely open to criticism on the toggle name - I'm not all that happy with it, but I don't want it to be too too long.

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
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/600440
base-commit: fe26bfef8c0855b6797f103d4354c25645fef303
