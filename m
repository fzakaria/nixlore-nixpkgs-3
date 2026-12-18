From: "GuilhermePSF" <GuilhermePSF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] souldew: init at 3.3.2
Date: Fri, 18 Dec 2026 23:31:02 +0000
Message-ID: <604445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604445
X-GitHub-Login: GuilhermePSF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218233102.qtL5pBTOOhqALWLbnbyWSd0csBAEHB-hmcc-ugLM5cs@z>

- New package: souldew v3.3.2 (GPL-3.0-or-later)
- Built from source with fetchFromGitHub + buildNpmPackage (--omit=dev), electron_43, jre on PATH
- Optional native emulator cores (tools/ctr, tools/native) are not built; falls back to EmulatorJS / external emulators
- Upstream commits vendored tools/upr/PokeRandoZX.jar and tools/upr-bridge/*.class

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
    - `nix-build -A souldew` -> `/nix/store/313nhmbcmnrpbdjg097q27msgn670929-souldew-3.3.2`
    - `nixfmt --check pkgs/by-name/so/souldew/package.nix` (exit 0)
    - `nixfmt --check maintainers/maintainer-list.nix` (exit 0)
    - `desktop-file-validate .../share/applications/souldew.desktop` (exit 0, no warnings)
    - Evaluated `meta` (`GPL-3.0-or-later`, `mainProgram = "souldew"`, `platforms = lib.platforms.linux`, matches `electron_43.meta.platforms`) and `lib.maintainers.guilhermepsf`
    - Verified wrapped `java` (`openjdk version "21.0.13.1"`)
    - Smoke-tested launching `./result/bin/souldew --user-data-dir=/tmp/souldew-smoke-test` (ran 5s until `timeout`, exit 124; served `GET /api/plus/dev/access`; non-fatal Wayland/Vulkan Chromium warning when `NIXOS_OZONE_WL=1`)
    - [ ] Full interactive gameplay test (ROM loading, emulator, randomizer, SoulLink sync)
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
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604445
base-commit: 044ee9dd9daa8f47de8c165167c9a7ddd75fe89e
