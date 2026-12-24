From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gotools: remove GOTOOLDIR hook
Date: Thu, 24 Dec 2026 08:07:13 +0000
Message-ID: <606810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606810
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support for this variable is patched into the toolchain [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/go/remove-tools-1.11.patch) (and originally in [this commit](https://github.com/NixOS/nixpkgs/commit/e7d4e7ebce32742923ac4d0cdb2d6a25f53e1a7d) back in 1.4). This is the only usage in tree, so I'm removing it here first as a non-mass-rebuild way to scream test in the hope of removing the patch in the future. None of the dependents CA hashes meaningfully change.

Having this patch causes code which uses this variable to look in the `gotools` package for tools, instead of the compiler-bundled tools. The issue with doing that is that this is a break in compatibility from other distributions: the upstream tarballs, Debian, and Fedora ship the compiler with the same toolset we do, but this variable causes NixOS to change that set to another one. The very best case is that something works on NixOS but is completely broken for other distros, and the worst case is that something is depending on a tool bundled with the compiler (e.g. link), but also uses `gotools`, and therefore can't access the tools it needs. Neither of those are particular likely, but it's not great hygiene in any case.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606810
base-commit: 0e55ccce49d3f5fcb0ee86cb51fc335f6fae8bf1
