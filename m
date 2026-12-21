From: "ginkogruen" <ginkogruen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gleam: 1.19.2 -> 1.20.0
Date: Mon, 21 Dec 2026 14:24:34 +0000
Message-ID: <605561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605561
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221142434.ld5IYoEmQAAEY9AwiZSPuef7xl-0EwP81hyQ7Frd-Vg@z>

**UN-DRAFT TODO LIST** (for myself):
- [x] Update hashes to final release version
- [x] Add link to release changelog & check if it works
- [x] Add changelog & changes to commit description
- [x] (Optionally) Add link to release post
- [x] Check if `rustPackages_1_100` is still necessary
- [ ] Run `nixpkgs-review` once more & test binary

---

Changelog: https://github.com/gleam-lang/gleam/blob/v1.20.0/CHANGELOG.md
Release Post: https://gleam.run/news/banning-zerover-and-verifying-semver

Changes done:

- I removed the patches as [upstream `zip` crate is now at `9.10.0`](https://github.com/gleam-lang/gleam/blob/b55dc18ec262a80206b5609aa397b1911ffdc92d/Cargo.lock#L4989).
- ~~I set `rustPlatform.buildRustPackage` to be the one from `rustPackages_1_100` as that is necessary to build. This can be reverted when the [default `rustPlatform.buildRustPackage` is not from `rustPackages_1_99`](https://github.com/NixOS/nixpkgs/blob/14c299212f5033f197dbecdd5a4f5a00fcab51b6/pkgs/top-level/all-packages.nix#L3632) anymore.~~
- I set tests to be skipped that were failing because they were unable to make HTTP requests (or where the snapshot test was failing because the HTTP error ends up in there).

I've been using the nightly version for a short while now and it works without issues.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605561
base-commit: 0adb31eb5bb6fd88388a0d81c2fde49a9440579d
