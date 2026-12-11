From: "wvhulle" <wvhulle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/bootvine: add kmscon.enable; bootvine: 0.2.0 -> 0.5.0
Date: Fri, 11 Dec 2026 19:36:15 +0000
Message-ID: <600978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600978
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211193615.xk9HwykE5VXWG-A8IGWCBxmIZrDtU6k_Sc8K5JWEHJg@z>

Adds `services.bootvine.kmscon.enable`, which runs bootvine inside [kmscon](https://github.com/kmscon/kmscon) in the initrd, in stage 2 and at shutdown. bootvine then draws with an anti-aliased TrueType font, with Nerd Font icons when the font has them, instead of the kernel's bitmap console font. Until now this option was only in bootvine's own flake module.

The option defaults to `services.kmscon.enable`. The kmscon package, font name and keyboard layout come from `services.kmscon`, and the font itself from `fonts.packages`. `bootvine copy-font-files` puts only the regular and bold files of that font into the initrd. kmscon, fontconfig and xkeyboard-config are added to the initrd only when the option is on. With it off, the initrd and units are the same as before.

Commits:

- **nixos/tests/bootvine: hold stage 2 with a shell loop.** This fixes the existing test. `hold-stage2` ran util-linux `script`, which isn't on the PATH of stage 2 units, so it failed at once and held nothing.
- **bootvine: 0.2.0 -> 0.4.0** (changelogs: [0.3.0](https://codeberg.org/wvhulle/bootvine/releases/tag/v0.3.0), [0.4.0](https://codeberg.org/wvhulle/bootvine/releases/tag/v0.4.0)). The option needs `copy-font-files` from 0.3.0, and 0.4.0 opens libfontconfig from `BOOTVINE_FONTCONFIG_LIBRARY`, which the module sets instead of `LD_LIBRARY_PATH`. 0.3.0 is **breaking**: keys under `colors` now take semantic colour names (`running`, `failed`, …), and console colour names move to `console-palette`. The test settings are updated in this commit, and there's a backward-incompatibility note in the 27.05 release notes.
- **nixos/bootvine: add kmscon.enable to draw with a TrueType font.**
- **nixos/tests/bootvine: add a machine that draws bootvine in kmscon.** The new machine checks that kmscon is the main process of `bootvine.service`, that bootvine found Nerd Font icons in the initrd, that kmscon loaded the regular and bold faces, and that the console is handed over in stage 2.

cc @tfc

AI disclosure: I used Claude Code to research upstream PRs, compute the version bump hashes, write the release notes and run the tests. I reviewed every commit and take responsibility for it.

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
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/600978
base-commit: baa8bc406213a476dffe177a9795231298c787e0
