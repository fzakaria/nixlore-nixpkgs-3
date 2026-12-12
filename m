From: "RichardScharf" <RichardScharf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] madness-interactive-reloaded: init at 0.51.1-beta
Date: Sat, 12 Dec 2026 20:28:52 +0000
Message-ID: <601528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601528
X-GitHub-Login: RichardScharf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212202852.1r7-e2LaEK-GbDFzz9QafphCWRi_lR4Lal_pGVh_4Yg@z>

[Madness Interactive Reloaded] by [Studio Minus] is a moddable action video game based on Madness Combat.

_Create your own character and fight your way through enemies who have done you wrong, with animations, graphics, and weapons that make you feel like you're playing in an original Madness Combat episode._
_Play through a short campaign to get revenge on a certain someone, while an original soundtrack by Lothyde plays in the background to feel even more immersed in the Madness universe. You can also play in experiment mode where you create your own scenarios to test and train your skills to become more efficient at killing agents._
_And just like the old Madness Interactive, modding is a very big part of the game. Development tools allow to easily create new levels, weapons, or apparel._

**AI disclaimer:** Google Gemini Neon (high) was used to draft and troubleshoot the package, the [AUR PKGBUILD] was used as guidance. The reviewing, building and testing of the package was done by me on NixOS 26.05


notes: 
- for cutscenes to work, EOL ffmpeg5.1 is required and thus added as a minimal version. (decode only, networking and programs disabled)
- to fix the assets (.png icons) in the experiment mode not displaying, caused by a version mismatch of skiasharp the appropriate version had to be pinned postPatch.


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
[Madness Interactive Reloaded]: https://github.com/studio-minus/madness-interactive-reloaded/
[Studio Minus]: https://studiominus.nl/madness-interactive-reloaded
[AUR PKGBUILD]: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=madness-interactive-reloaded

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601528
base-commit: db7fbe5da83ab225e14511c3e77ffc9721b4f8b6
