From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dockpin: init at 2.3
Date: Thu, 03 Dec 2026 22:58:07 +0000
Message-ID: <597245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597245
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203225807.YeINO2C8ftFXVmtEbTFfKW-EXCR3H7_p3cC0jBuNUOs@z>

## Description

New package `dockpin` 2.3 ([green2grey/DockPin](https://github.com/green2grey/DockPin), MIT): a menu bar app that keeps the macOS Dock on a chosen display.

### Build

- Built with SwiftPM straight from source, so without Xcode and without Sparkle.
- Sparkle is turned off by the upstream switch `DOCKPIN_WITHOUT_SPARKLE`. I contributed it in green2grey/DockPin#7; it is included since v2.3.
- In the macOS 27 SDK, SwiftUI's `@State` is a macro. Its plugin ships only with Xcode, so `open-apple-macros` is set in `buildInputs`. This is the free option from the nixpkgs Swift documentation; `darwin.xcode-macros` would be unfree.

### Bundle

- Layout follows the README section "Without the built-in updater": Info.plist, icon, `CHANGELOG.md` and every `.lproj` (`en`, `zh-Hans`).
- The `SU*` keys are removed from Info.plist. Updates come only through Nix, and the app's settings say so.
- Ad-hoc signature with `rcodesign` and the bundle ID `com.green2grey.DockPin`. I deliberately did not set a custom designated requirement that checks only the bundle ID: with it, any ad-hoc signed program with this bundle ID would inherit the Accessibility permission. This means, however, that macOS may ask for the permission again after an update. Upstream describes this behaviour in its README.

Checked on the finished bundle:
- `otool -L`: no Sparkle, only system libraries
- `plutil -lint Info.plist`: OK, no `SU*` keys left
- `codesign --verify --deep --strict`: OK

### Other

- `meta.platforms` is only `aarch64-darwin`, because that is the only platform I built and tested on. Upstream requires macOS 13 or later.
- `passthru.updateScript = nix-update-script { }`
- New maintainer entry `tioan` in a separate commit (`maintainers: add tioan`)

### AI use

I used Claude Code (Claude Opus 5.5) to create this PR. The affected commits carry the trailer `Assisted-by: Claude Code (Claude Opus 5.5)`. I reviewed the changes, built them myself and tested the app. I wrote this description in German and translated it with Claude Code (Claude Opus 5.5).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
    - Launched `DockPin.app`, Dock stayed on the chosen display
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
    - aarch64-darwin: 1 package built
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
GitHub: https://github.com/NixOS/nixpkgs/pull/597245
base-commit: 515ad50cabb3d6ec4a34021bc17bcd71178632e9
