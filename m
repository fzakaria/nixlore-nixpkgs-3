From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] release-unfree-redistributable: evaluate license expressions
Date: Tue, 15 Dec 2026 20:27:29 +0000
Message-ID: <602941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602941
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215202729.DEEuM4KA1a2CT4IxHzj9uGvRL3DrteRUU8siYOZ3S9k@z>

**nix-community hydra builds and pushes packages that are marked as none redistributable to the nix-community binary cache.**

## Things done

The current `isRedistributable` incorrectly treats a list of licenses where one is redistributable as redistributable even when others are not redistributable.

The other issue is that license expressions are not evaluated correctly, leading to some packages not being build even though they are redistributable.

I noticed this after [this PR](https://github.com/NixOS/nixpkgs/pull/592126) that started correctly using license expression for a package I maintain and the package disappearing from nix-community hydra's jobset.

Changing the checks to correctly (as far as I can reason about) evaluate license expressions add 4 packages to the jobset and removes 60 (listed further down).

I mostly used this (and some nushell scripting) to verify the change:
```nix
# Originally generated with LLM Qwen3.8-Flash then modified
with import ./lib;
let
  f = p:
    concatLists (
      collect isList (
        mapAttrsRecursiveCond
          (a: a ? recurseForDerivations)
          (p: v: optional (v != { }) (concatStringsSep "." p))
          (import (p + "/pkgs/top-level/release-unfree-redistributable.nix") { })
      )
    );
in
{
  added = subtractLists (f <nixpkgs>) (f ./.);
  removed = subtractLists (f ./.) (f <nixpkgs>);
}
```
Not sure if I should tag the package maintainers that are effected by this so they can check if their licenses are still correct (Only checked a handful against upstream). For now waiting for review.

Added because license expression says redistributable:

- acl2
- graphite
- hailo8-firmware
- taradino-shareware

Removed because license expression says none redistributable:

- _2ship2harkinian
- _86box-with-roms
- android-studio-for-platform
- androidStudioForPlatformPackages.canary
- androidStudioForPlatformPackages.stable
- apple-cursor
- arma3-unix-launcher
- bambu-studio
- banjorecomp
- bombsquad
- caja-dropbox
- celeste64
- epson-201106w
- epson-201401w
- epson-202101w
- epson-inkjet-printer-workforce-840-series
- epson-workforce-635-nx625-series
- epson_201207w
- ete
- etlegacy
- exegol
- fcitx5-pinyin-minecraft
- fcitx5-pinyin-moegirl
- fleet-orbit
- frogatto
- intel-oneapi-toolkit
- isle-portable
- katawa-shoujo-re-engineered
- lighthouse-bk64
- mariokart64recomp
- moon-child-fe
- n64recomp
- osu-lazer
- p7zip-rar
- perfect_dark
- python313Packages.licomp-gnuguide
- python313Packages.pypemicro
- python314Packages.licomp-gnuguide
- python314Packages.pypemicro
- rgl
- rime-moegirl
- rotp
- rpcs3
- shipwright
- space-cadet-pinball
- spaghettikart
- stalwart-enterprise
- stalwart-migrate-enterprise
- starfox64recomp
- starship-sf64
- stone-kingdoms
- tetrio-plus
- torch
- vcv-rack
- vidmerger
- xf86-video-neomagic
- yeetgif
- zapp
- zelda64recomp
- zsh-abbr

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602941
base-commit: 254ee68c13b71df0e3b729f727430d87a3b57574
