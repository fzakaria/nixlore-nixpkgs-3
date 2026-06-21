From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix{d,f,t}: migrate to by-name
Date: Sun, 21 Jun 2026 19:39:04 +0000
Message-ID: <534012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534012
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260621193904.5ulRl2J43BFOYNIBlHopfsHafpWgnZmJ8BohLCKoqic@z>

This pull request refactors the packaging of the `nixd` language server and its supporting libraries by splitting their definitions into separate package files and removing the previous monolithic package. This improves maintainability and modularity. The most important changes are:

**Refactoring and Modularization:**

* Split the previous all-in-one `nixd` package definition in `pkgs/development/tools/language-servers/nixd/default.nix` into three separate packages: `nixd`, `nixf`, and `nixt`, each with its own file (`package.nix`) under `pkgs/by-name/ni/` for better separation of concerns and maintainability. [[1]](diffhunk://#diff-969ba1739d6853b40d4ebbf375e7a7811884d4aa2efdabbc516235118ab84d82L1-L166) [[2]](diffhunk://#diff-219fffb16e0a8e663b8b35fde24a8830ee1e001f47ecd84cb49438c71b5fc7cbR1-R83) [[3]](diffhunk://#diff-c16a680874dc2cf0aa80b907a1ad4ec735a6a0a3f275629009740bee8295d0f4R1-R80) [[4]](diffhunk://#diff-ce3e3e7bed282a1d9db5a655a6ecd96c239de90a0b6e89262a4c408662fdab05R1-R78)

**New Package Definitions:**

* Added `pkgs/by-name/ni/nixd/package.nix` for the main language server, `nixd`.
* Added `pkgs/by-name/ni/nixf/package.nix` for the Nix language frontend library, `nixf`.
* Added `pkgs/by-name/ni/nixt/package.nix` for the supporting C++ nix wrapper library, `nixt`.

**Top-level Package Inclusion:**

* Removed the old `nixd`, `nixf`, and `nixt` package inheritance from the top-level `all-packages.nix`, likely in preparation for adopting the new package structure.

These changes make the codebase more modular and easier to maintain by isolating each component into its own package definition.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/534012
base-commit: 7fbdcbacf1796bf7c33dc726636e4f9f5b0df52b
