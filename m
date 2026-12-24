From: "caoculus" <caoculus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ultradefrag: init at 5.0.0AB.8
Date: Thu, 24 Dec 2026 00:37:21 +0000
Message-ID: <606718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606718
X-GitHub-Login: caoculus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224003721.k54YExSHJe4KulKiEv7t-9ZTPeNrMzQ_T9AhAELAzrs@z>

Add `ultradefrag` 5.0.0AB.8, a command-line tool for defragmenting NTFS file systems on Linux.

The source is fetched from an Internet Archive snapshot, since the [original upstream](http://jp-andre.pagesperso-orange.fr/advanced-ntfs-3g.html) no longer exists. The exact link I used is from [this suggestion](https://web.archive.org/web/20250818194631/https://aur.archlinux.org/packages/udefrag#comment-895958) in an AUR packaging of the same program.

Patches for fixing the build were adapted from [this commit](https://github.com/749/UltraDefrag4Linux/commit/ab22c78a3a20561590b567d2d41e7e88ebf97a53) of [this fork](https://github.com/749/UltraDefrag4Linux.git). I opted for using patching the original source instead of using the fork since the changes are more minimal.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606718
base-commit: 8f8a1bc3342a88f3f52434bff1829a82643f07d1
