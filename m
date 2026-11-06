From: "MaximilienNaveau" <MaximilienNaveau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Trampoline init
Date: Fri, 06 Nov 2026 11:57:45 +0000
Message-ID: <583984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583984
X-GitHub-Login: MaximilienNaveau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106115745.eDy3ix9IdDepvj--OfgAC1b4jrCJTmvSZfIY4NKEkKU@z>

Trampoline is a French word game designed by Michel Cheenne (GPL-3.0-only): build 13 nine-letter
words on a board, with tiles whose two faces carry different letters.
Homepage: https://github.com/MaximilienNaveau/trampoline — playable in a browser at
https://maximiliennaveau.github.io/trampoline/

The package follows `pixelorama`: it exports the game with `godot_4_7` and its source-built
`export-template`, and refuses to build with a Godot minor version other than the one the
project declares. The music and sound effects are not in the repository: they are generated
at build time from `tools/audio/` (Python + fluidsynth with `soundfont-generaluser-gs`, sox,
ffmpeg). I am the game's author and add myself as maintainer.

AI disclosure: the package expression, the maintainer entry and this description were drafted
with Claude Code (Claude Opus 5.5), as noted by the `Assisted-by:` trailer on both commits.
I reviewed and tested them myself (built, ran the game, ran `nixpkgs-review`) and maintain the
upstream project.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/583984
base-commit: a9e9ea4fb7bfe099fbe8afef255d5b60ac9e2b59
