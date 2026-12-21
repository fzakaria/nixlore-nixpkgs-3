From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lilypond-with-fonts: fix darwin fonts
Date: Mon, 21 Dec 2026 22:52:55 +0000
Message-ID: <605748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605748
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221225255.wDbwdsvcjI3dfl3hQ2vratS_-yVbSJCOWlzpayEH4KA@z>


* fixes #475517
  * As neither MacOS nor nix-darwin generate `/etc/fonts/fonts.conf` (the default place where lilypond looks for fonts), we use `makeFontsConf` to generate the list of paths to check, to ensure all system fonts are available to lilypond

Before the fix:
```
Config files: /nix/store/9r1lgf41ms2d0ai4nqaiyfq959hz3p57-lilypond-2.26.0/share/lilypond/2.26.0/fonts/00-lilypond-fonts.conf
Config files: /nix/store/9r1lgf41ms2d0ai4nqaiyfq959hz3p57-lilypond-2.26.0/share/lilypond/2.26.0/fonts/99-lilypond-fonts.conf
```
After the fix:
```
Config files: /nix/store/9q8ik2h0ax27i0qrcc40lzwmiaii6yx6-lilypond-2.26.0/share/lilypond/2.26.0/fonts/00-lilypond-fonts.conf
Config files: /nix/store/bp0bmdz0rljnil5nbc5cs8zsxkx1nj07-fonts.conf
Config files: /nix/store/9q8ik2h0ax27i0qrcc40lzwmiaii6yx6-lilypond-2.26.0/share/lilypond/2.26.0/fonts/99-lilypond-fonts.conf
Font dir: /Users/USER/.local/share/fonts
Font dir: /etc/profiles/per-user/USER/share/fonts
Font dir: /run/current-system/sw/share/fonts
Font dir: /Users/USER/.nix-profile/lib/X11/fonts
Font dir: /Users/USER/.nix-profile/share/fonts
Font dir: /Users/USER/Library/Fonts
Font dir: /usr/share/fonts
Font dir: /usr/local/share/fonts
Font dir: /Library/Fonts
Font dir: /System/Library/Fonts
Font dir: /nix/var/nix/profiles/default/lib/X11/fonts
Font dir: /nix/var/nix/profiles/default/share/fonts
Font dir: /nix/store/p4c11wlqqaf37p2iqmmc6lr86dicjwz2-dejavu-fonts-minimal-2.37
Font dir: /Library/Fonts/Nix Fonts
Font dir: /System/Library/Fonts/Supplemental
Font dir: /nix/store/p4c11wlqqaf37p2iqmmc6lr86dicjwz2-dejavu-fonts-minimal-2.37/share
Font dir: /Library/Fonts/Nix Fonts/pfqavvk5qi7671ga148w5rysx08skz1c-sf-nerd
Font dir: /nix/store/p4c11wlqqaf37p2iqmmc6lr86dicjwz2-dejavu-fonts-minimal-2.37/share/fonts
Font dir: /nix/store/p4c11wlqqaf37p2iqmmc6lr86dicjwz2-dejavu-fonts-minimal-2.37/share/fonts/truetype
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605748
base-commit: ef080a4e50e3bbd684437b95b8492d03e936441c
