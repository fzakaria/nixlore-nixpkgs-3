From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.05] flake-checker: 0.2.15 -> 0.2.16
Date: Wed, 16 Dec 2026 14:15:47 +0000
Message-ID: <603209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603209
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a backport of #600530 to the `release-26.05` branch.

At the moment, [`CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/37abfe5bef3aad304f0ee73b08f989196abde9d8/CONTRIBUTING.md#changes-acceptable-for-releases)

> ### Changes acceptable for releases
> [release-acceptable]: #changes-acceptable-for-releases
>
> Only changes to _supported_ releases may be accepted.
> The oldest supported release (`YYMM`) can be found using
> ```
> nix-instantiate --eval -A lib.trivial.oldestSupportedRelease
> ```
>
> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

Looking at [the changelog for version 0.2.16 of Nix Flake Checker](https://github.com/DeterminateSystems/flake-checker/releases/tag/v0.2.16), I don’t see any breaking changes. Three out of the five changes appear to be internal changes that don’t directly affect Nix Flake Checker’s output. Two out of the five changes (the updates to `ref-statuses.json`) add new functionality to Nix Flake Checker (they add support for Nixpkgs’s 26.11 branches).

I manually tested the new `flake-checker` executable on `x86_64-linux`. It gave errors when I expected it to give errors, and it did not give errors when I expected it to not give errors.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `ff37012654dce9428f4f74c4fc9eafa13f190abb`

---
### `x86_64-linux`

  ✅ 1 package built:

- flake-checker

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
GitHub: https://github.com/NixOS/nixpkgs/pull/603209
base-commit: f3dc209f45a3ac973b0a12430ee24fbbcfec9a9e
