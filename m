From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] taffybar: simplify callPackage arguments and migrate to by-name
Date: Thu, 09 Jul 2026 20:49:57 +0000
Message-ID: <540104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540104
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260709204957.BReYticZ2pvcafXsYO1-UO7uxcxJ1iPKQHd36apc4Sg@z>

This pull request refactors the packaging of `taffybar` by moving its Nix expression to a new location and updating how its dependencies are imported. The main goal is to align with the new package organization and simplify dependency management.

**Package relocation and dependency management:**

* Moved the `taffybar` package definition from `pkgs/applications/window-managers/taffybar/default.nix` to `pkgs/by-name/ta/taffybar/package.nix`, reflecting the new package naming convention.
* Updated the way dependencies are imported in the `taffybar` package definition to use `haskellPackages` for `ghcWithPackages` and `taffybar`, improving consistency with other Haskell packages. [[1]](diffhunk://#diff-158bd129b941e4aa1a4afb32a280796a102a7d944959858c7d715a111e8638d0L3-R3) [[2]](diffhunk://#diff-158bd129b941e4aa1a4afb32a280796a102a7d944959858c7d715a111e8638d0R16)
* Removed the previous `taffybar` entry from `pkgs/top-level/all-packages.nix`, as it is now handled by the new package structure.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/540104
base-commit: e6d7c48cb1f7a96ab92344d4af337f89c9db448c
