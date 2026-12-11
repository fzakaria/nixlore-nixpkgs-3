From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] python3Packages.boost: build only boost::python
Date: Fri, 11 Dec 2026 15:23:20 +0000
Message-ID: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152320.G3EIziXCOFdsdbu2sOrgATd4fbosVfbt2qctqIMgBj4@z>

Hi,

This PR configure the boost build system to build *only* boost python in `python3Packages.boost`.

It save resources, but also fix issues when both `pkgs.boost` and `python3Packages.boost` are used, and the 2 eg. `libboost_serialization.so` conflict with each other depending on the link order of the different dependencies.

At first I thought this would break many packages which declare a dependency on `python3Packages.boost` while also requiring `pkgs.boost`, but actually they were quite few in the ~5000 packages I did rebuild to check that (`nix-eval-jobs` on `lib.recurseIntoAttrs pkgs.python3Packages` with a valid `--check-cache-status` on nixos-unstable, diffed with the same on that pr to see which one should be rebuild).

Some packages did need some additional cmake tweaking to remove use of legacy FindBoost.cmake, but that is not a big issue.

Also, several packages had unrelated test issues for me: I'm not sure if we should include that here or not.

This follow debugging of https://github.com/stack-of-tasks/pinocchio/issues/2885 in https://github.com/stack-of-tasks/pinocchio/pull/2998

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/600851
base-commit: 98156dbbed254cbbbe2f6458f7cd8a4b158441cd
