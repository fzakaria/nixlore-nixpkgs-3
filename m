From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dockpin: init at 2.3.1
Date: Thu, 03 Dec 2026 22:58:07 +0000
Message-ID: <597245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597245
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203225807.JWGplkNyfZqVc6O8UiT4hKUZo5y_ftJWI5xUnLrjQWE@z>

## Description

New package `dockpin` 2.3.1 ([green2grey/DockPin](https://github.com/green2grey/DockPin), MIT): a menu bar app that keeps the macOS Dock on a chosen screen.

### Name conflict

#515481 (`dockpin: init at 0.3.0`) wants to use the same attribute name for a different program, which pins Docker images. Both PRs cannot land under `dockpin`.

### Build

- Built with SwiftPM directly from source, so without Xcode and without Sparkle.
- Sparkle is turned off through the upstream switch `DOCKPIN_WITHOUT_SPARKLE`. I contributed it in green2grey/DockPin#7; it has been included since v2.3.
- In the macOS 27 SDK, `@State` from SwiftUI is a macro. The corresponding plugin only ships with Xcode, which is why `open-apple-macros` is in `buildInputs`. That is the free variant from the Swift documentation of nixpkgs; `darwin.xcode-macros` would be unfree.
- `strictDeps` and `__structuredAttrs` are set, as nixpkgs-vet requires.

### Bundle

- The layout follows the README section "Without the built-in updater": Info.plist, icon, `CHANGELOG.md` and all `.lproj` (`en`, `zh-Hans`).
- The `SU*` keys are removed from Info.plist. Updates only come through Nix, and the app's settings say so too.
- Ad-hoc signature with `rcodesign` and the bundle ID `com.green2grey.DockPin`. I deliberately did without a custom designated requirement that only checks the bundle ID: with it, every ad-hoc signed program with this bundle ID would inherit the Accessibility permission. The price for this: macOS may ask for the permission again after an update. Upstream describes this behaviour in the README.

Checked on the finished bundle:
- `otool -L`: no Sparkle, only system libraries
- `plutil -lint Info.plist`: OK, no `SU*` keys any more
- `codesign --verify --deep --strict`: OK

### Other

- `meta.platforms` is only `aarch64-darwin`, because I have only built and tested there. Upstream requires macOS 13 or newer.
- `passthru.updateScript = nix-update-script { }`
- New maintainer entry `tioan` in its own commit (`maintainers: add tioan`)

### AI use

I used Claude Code for this PR (Claude Opus 5.5, for the package commit additionally Claude Sonnet 5.6). The affected commits carry the matching `Assisted-by` trailer. I reviewed the changes, built them myself and tested the app. I wrote this description in German and translated it with Claude Code.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
    - Launched `DockPin.app` (2.3.1)
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
    - 2.3.1 is only built with `nix-build`; `nixpkgs-review` last ran for 2.3.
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
