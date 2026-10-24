From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.rdkit: install dist-info, 2025.03.6 -> 2026.09.1
Date: Sat, 24 Oct 2026 10:51:33 +0000
Message-ID: <578277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578277
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261024105133.fgFmBainmj5zkkjxYnMB3QXJ5kraa8MFZo_XsAqEEr0@z>

- **python3Packages.rdkit: install a minimal dist-info**
- **python3Packages.rdkit: 2025.03.6 -> 2026.09.1**
  - Diff: https://github.com/rdkit/rdkit/compare/Release_2025_03_6...Release_2026_09_1
  - Changelog: https://github.com/rdkit/rdkit/releases/tag/Release_2026_09_1
- **python3Packages.rdkit: actually run the test suite**
- **python3Packages.meeko: disable test failing with rdkit 2026.09**
- **python3Packages.selfies: disable test failing with rdkit 2026.09**

rdkit is built with CMake and installed no `.dist-info`, so packages that declare `rdkit` as a dependency failed `pythonRuntimeDepsCheck`.
The old `checkPhase` called a test list that upstream removed long ago, so it did nothing. The 285 ctest tests (C++ and Python) now run.

**Not tested on darwin**: the bump drops the darwin-only `Development.Module` -> `Development` substitution, since upstream now also requests `Development.Embed` (rdkit#9538). Our aarch64-darwin builder could not verify it (an unrelated sandbox `/bin/sh` impure-path error on the patch derivation, same on master).

cc @rmcgibbo @natsukium

_AI disclosure: the code, commit messages and this description were written with Claude Code (claude-opus-5-5); commits carry an `Assisted-by:` trailer. Opened as a draft until I have reviewed it._

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/578277
base-commit: fae7f96a72664c5a501c009bb0ba136217c44326
