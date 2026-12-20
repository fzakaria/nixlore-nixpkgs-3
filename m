From: "trosler-helsing" <trosler-helsing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Mintlify init
Date: Sun, 20 Dec 2026 20:34:25 +0000
Message-ID: <605194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605194
X-GitHub-Login: trosler-helsing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220203425.qVRVWTqNE2OHHxbcGO-8AZGl6wAf1MeJc8-jsEHf8dA@z>

### Summary

This PR adds **Mintlify** (`mint`), a documentation platform CLI used to preview, validate, and deploy documentation sites.

- **Upstream source**: Closed-source npm package published as `mint`.
- **Closure optimization**: Keytar intermediate build files are stripped in `postInstall`, bringing closure size down from 681 MiB to 256.2 MiB (`aarch64-darwin`) / 292.5 MiB (`x86_64-linux`) and removing Python/build tooling from the runtime closure. `disallowedRequisites` guards against regressions.
- **Darwin support**: Compiles `keytar` with `clang_20` to avoid build failures with Clang >= 21 and the bundled legacy `node-addon-api`.
- **Runtime wrappers**: Prefixes `PATH` with `nodejs` (required as the CLI spawns child processes using bare `node`) and sets `MINTLIFY_DISABLE_AUTOUPDATE=1` to disable background `npm install -g` updates.
- **Licenses**: Contains Elastic License 2.0 (`elastic20`, unfree), Apache-2.0 (`asl20`), and LGPL-3.0-or-later (`lgpl3Plus`). Requires `NIXPKGS_ALLOW_UNFREE=1`.
- **NixOS note**: Tested on macOS and Ubuntu. On NixOS, dynamically downloaded assets/binaries during local preview may require `nix-ld`.

---

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-darwin
  - [ ] aarch64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files in `./result/bin/` (`mint version`, `mint --help`, `mint status`).
  - [x] Functional preview verification: created a docs site with `mint new` and verified build with `mint validate`.
  - [x] Verified native bindings for `keytar` and `@parcel/watcher` in `installCheckPhase`.
  - [x] Package tests at `passthru.tests`.
- [Nixpkgs Release Notes]
  - [ ] Package update: not applicable (new package).

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605194
base-commit: 1dc1fa7902e3b442f5011a953342821a64375925
