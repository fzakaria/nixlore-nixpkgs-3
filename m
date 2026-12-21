From: "swsammy" <swsammy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libgit2_2: init at 2.0.0; nixVersions.git: 2.37pre20261202_edcb7373 -> 2.37pre20261220_2984107c
Date: Mon, 21 Dec 2026 04:12:06 +0000
Message-ID: <605333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605333
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221041206.USHsTqSNgTSyg4iKkqWytwsqWudtT-usu8GBf5-9dV8@z>

Following https://github.com/NixOS/nix/pull/16997 (SHA-256 Git repository support) and https://github.com/NixOS/nix/pull/17056 (`libgit2` 2.0.0 support) landing on Nix `master`, this PR:

1. **Adds `libgit2_2` at `2.0.0`** ([v2.0.0 release](https://github.com/libgit2/libgit2/releases/tag/v2.0.0)) in `pkgs/top-level/all-packages.nix` by parameterizing `pkgs/by-name/li/libgit2/package.nix`, so existing `libgit2` (1.9.x) dependents do not break or rebuild while avoiding expression duplication.
   - Uses version-gated conditionals for `>= 2.0` to switch to the updated CMake flags (`USE_REGEX=pcre2`, `USE_AUTH_NEGOTIATE`, `USE_COMPRESSION=zlib`), skip the obsolete `EXPERIMENTAL_SHA256` flag and `git2-experimental` header symlink (SHA-256 object format is standard in 2.0), and select `2.0`-appropriate `passthru.tests`.
2. **Updates `nixVersions.git` (`nixComponents_git`)** from `2.37pre20261202_edcb7373` to `2.37pre20261220_2984107c` and wires `nixComponents_git` to `libgit2_2` via `overrideScope`.
   - Adds version-gated compatibility for `>= 2.37pre20261220`:
     - Builds the six `lib*-c` libraries with `-Ddefault_library=both` when `withPluginCAPI` is enabled (preserving `.override { withPluginCAPI = ... }` across all releases).
     - Gates `libsodium` in `nix-util` to `< 2.37pre20261220`.
     - Adds `python3` to `nix-store-tests.tests.run` `nativeBuildInputs` for `>= 2.37pre20261220`.
   - Adds `libgit2_2.passthru.tests` covering `nixComponents_git` fetchers unit tests (and `nix-functional-tests` on native dynamic Unix builds).

`libgit2` (`1.9.7`) and `nixVersions.{nix_2_34,nix_2_35,nix_2_36}` produce identical derivations with no rebuilds.

Assisted-by: Antigravity (Gemini 4 Neon)

cc @xokdvium

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
    - Verified `nix version --json` reports `libraries.libgit2 == "2.0.0"` and fetched a live GitHub SHA-256 repository (`github:xokdvium/test-sha256` and `builtins.fetchGit`) on both `x86_64-linux` and `aarch64-linux`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
    - Built and passed `libgit2_2` (`libgit2_tests`, independently verified on commit 1), `nixVersions.git` (all 5 unit test suites + `nix-functional-tests`: 236 Ok / 0 Fail on `x86_64-linux`, 237 Ok / 0 Fail on `aarch64-linux`, including `plugins:export-c-api` and `git-sha256` tests), and `libgit2_2.tests` (`nix-fetchers` and `nix-functional`) on both `x86_64-linux` and `aarch64-linux`.
    - Verified `nixpkgs-vet`, `nixfmt --check`, zero derivation changes for `libgit2` and `nixVersions.nix_2_{34,35,36}`, `.override { withPluginCAPI = false; }` across all 6 C API libraries, and cross-evaluation (`pkgsCross.aarch64-multiplatform`).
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605333
base-commit: 13c068f9288fc03384bbfc5f3cefc294b39fd8b9
