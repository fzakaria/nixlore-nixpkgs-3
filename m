From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] redland: update callers to librdf_redland, add alias in haskell common configuration
Date: Wed, 23 Dec 2026 12:15:02 +0000
Message-ID: <606384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606384
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223121502.ds1nD1sxg7P8IZoNhEzox5KVSqCbgo-EoPX9WZLjFO4@z>

### Description

Removes the legacy `redland = librdf_redland;` alias from `pkgs/top-level/all-packages.nix` without adding any new aliases to `pkgs/top-level/aliases.nix`, and updates the remaining internal references to use `librdf_redland` directly alongside `librdf_raptor2` and `librdf_rasqal`.

### Summary of Changes
- **`pkgs/top-level/all-packages.nix`**: Removed `redland = librdf_redland; # added 2018-04-25`.
- **`pkgs/by-name/re/redstore/package.nix`**: Replaced `redland` with `librdf_redland`.
- **`pkgs/by-name/so/sonic-visualiser/package.nix`**: Replaced `redland` with `librdf_redland`.
- **`pkgs/development/r-modules/default.nix`**: Updated `PKGCONFIG_CFLAGS` and `PKGCONFIG_LIBS` to reference `pkgs.librdf_redland`.
- **`pkgs/development/haskell-modules/configuration-common.nix`**: Added an override (`redland = super.redland.override { redland = pkgs.librdf_redland; };`) to avoid an evaluation error after removing the `redland` alias from `all-packages.nix`.

Any broader renaming of the `librdf_{raptor2,rasqal,redland}` family can be handled separately in a dedicated PR.

PR Summary Generated with Gemini 4

Assisted-by: Gemini 4

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/606384
base-commit: 614be9fb89b9628c6b21e758368c4b2a6213451e
