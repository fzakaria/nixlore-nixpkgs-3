From: "amdlift" <amdlift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lichii: init at 457
Date: Wed, 02 Dec 2026 05:53:04 +0000
Message-ID: <596440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440
X-GitHub-Login: amdlift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202055304.oTujzGXSP7Cc81iDV0a-LPhirkjB9AzWjuWLezBSx3o@z>

Adds [Lichii](https://github.com/zortos293/lichii), a Nintendo Switch emulator.

Notes for reviewers:
- `xxHash`, `zstd` and `zbic` are fetched separately and passed to CMake through `*_CUSTOM_DIR` because upstream needs a specific commit. Everything else uses system libraries via `CPMUTIL_FORCE_SYSTEM`.
- `nx_tzdb.nix` builds the Switch time zone database the emulator expects at `YUZU_TZDB_PATH`.
- The package ships no keys or firmware; users have to dump their own.
## Things Done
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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596440
base-commit: 11a9e709ce08e467dd3cd08588a2e18c71d00a58
