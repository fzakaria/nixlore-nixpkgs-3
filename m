From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] wine64: build with LLVM from Nixpkgs instead of a binary distribution
Date: Sun, 06 Dec 2026 13:55:24 +0000
Message-ID: <598316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598316
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206135524.ErC17DbIr7mNFgsmYIxVDM9-S1ubcfNbUujcp8GL5MY@z>

This package moves Wine from a pre-packaged binary build of LLVM to LLVM from Nixpkgs. It builds off of https://github.com/NixOS/nixpkgs/pull/597544, which added support for ARM64EC and fixed MinGW LLVM support in Nixpkgs.

I have approached this build by updating the  private llvm-package to (more or less) mirror the layout of the llvm-ming distribution while using Clang from the required cross-package sets. Because of the way our LLVM is packaged, this means the same unwrapped Clang is used to build them (so we’re not building LLVM four times) with target-specific wrappers and libraries (compiler-rt and libc++).

It is not exposed because the desired direction for packages like FEX appears to be that they are built via `crossPkgs` instead of using cross-compilers in a native derivation. This will require changes to https://github.com/NixOS/nixpkgs/pull/596488, which adds a build of the FEX DLLs for use with Wine, but that should be doable (e.g., like DXVK).

Once this is merged, I’ll rebase https://github.com/NixOS/nixpkgs/pull/596152 and fix the merge conflicts this will create.

##### Maintainer pings

cc @avnik @bendlas @jmc-figueira @kira-bruneau @7c6f434c @reckenrode

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/598316
base-commit: 007d207c83ec4c57c10a3770a3b65d863fdaede3
