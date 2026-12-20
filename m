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
Message-ID: <20261220203425.J4O75e0579vAP1ijk1sEzWIxRjt4QJOoGSqqz6TV0aQ@z>

### Summary

Adds the [Mintlify](https://mintlify.com) CLI (`mint`), used to preview, validate and deploy documentation sites. It's packaged from the npm release.

Notes for reviewers:
- Unfree: parts of the CLI are under the Elastic License 2.0 (alongside Apache-2.0 and LGPL-3.0+ code).
- On Darwin, keytar is built with `clang_20`, because its bundled node-addon-api fails to compile with Clang >= 21.
- keytar's leftover build files are removed in `postInstall`, which shrinks the closure from ~681 MiB to ~256 MiB and keeps Python out of the runtime closure. `disallowedRequisites` makes sure they don't come back.
- The wrapper sets `MINTLIFY_DISABLE_AUTOUPDATE=1`, because the Nix store is read-only.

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
