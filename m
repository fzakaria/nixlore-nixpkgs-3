From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] icingaweb2{,-ipl,-thirdparty}: migrate to by-name; use strictDeps, structuredAttrs, and finalAttrs
Date: Mon, 13 Jul 2026 21:36:32 +0000
Message-ID: <541605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541605
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260713213632.nDnbAfPjSXS_h7OWoL22C02lK0rZbbZFxcFsydjjyns@z>

This pull request refactors the packaging of `icingaweb2` and its related packages by moving them from `pkgs/servers/icingaweb2` to the `pkgs/by-name/ic/icingaweb2` directory, and updates their Nix expressions for improved maintainability and consistency. It also updates references in `all-packages.nix` to use the new paths and package definitions.

**Refactoring and File Structure Changes:**

* Moved `icingaweb2`, `icingaweb2-ipl`, and `icingaweb2-thirdparty` package definitions from `pkgs/servers/icingaweb2` to `pkgs/by-name/ic/icingaweb2`, and updated all related references in `all-packages.nix` to point to the new locations. [[1]](diffhunk://#diff-916d20aa458170f4efa30410e7bf370b13d5eb3903ad922d5f1f95c73d888490L10-R23) [[2]](diffhunk://#diff-b3d3d8b96a60eca1278c9f7ffd83537dc1a3e0a215940fc53b64a6a9c184e3b0L8-R21) [[3]](diffhunk://#diff-cb5676e2ce49181624a4dc37188dd0e7c89057f7753fad64d8e02bb60c50d0e2L8-R21) [[4]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L7387-R7392)

**Nix Expression Modernization:**

* Refactored the package definitions to use the `stdenvNoCC.mkDerivation (finalAttrs: { ... })` style instead of the older `rec` form, and replaced the `rev` attribute with `tag` for fetching sources from GitHub. [[1]](diffhunk://#diff-916d20aa458170f4efa30410e7bf370b13d5eb3903ad922d5f1f95c73d888490L10-R23) [[2]](diffhunk://#diff-b3d3d8b96a60eca1278c9f7ffd83537dc1a3e0a215940fc53b64a6a9c184e3b0L8-R21) [[3]](diffhunk://#diff-cb5676e2ce49181624a4dc37188dd0e7c89057f7753fad64d8e02bb60c50d0e2L8-R21)
* Added `strictDeps = true` and `__structuredAttrs = true` to all three package definitions for stricter dependency management and improved attribute handling. [[1]](diffhunk://#diff-916d20aa458170f4efa30410e7bf370b13d5eb3903ad922d5f1f95c73d888490L10-R23) [[2]](diffhunk://#diff-b3d3d8b96a60eca1278c9f7ffd83537dc1a3e0a215940fc53b64a6a9c184e3b0L8-R21) [[3]](diffhunk://#diff-cb5676e2ce49181624a4dc37188dd0e7c89057f7753fad64d8e02bb60c50d0e2L8-R21)

**Cleanup:**

* Updated the theme module references in `icingaweb2Modules` to use the new paths under `by-name/ic/icingaweb2`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/541605
base-commit: e10db2e5bbdda05da6ef2fa34b9a44f2086f6762
