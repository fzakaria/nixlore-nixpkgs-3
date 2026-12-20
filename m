From: "neolouker" <neolouker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rimstack: 1.1.0 -> 1.2.1
Date: Sun, 20 Dec 2026 21:21:16 +0000
Message-ID: <605222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605222
X-GitHub-Login: neolouker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220212116.G6OvycYd8mXSVEw0kMpqG0INBGgBI39QIl3F9Z7oXPQ@z>

RimStack 1.2 moves from Qt to GPUI-fast, requiring updated build dependencies and runtime wrapping. On Darwin, shaders are compiled at runtime because the Nix Darwin SDK lacks the Metal shader compiler.

The desktop integration patch prevents RimStack from creating a launcher that bypasses the Nix wrapper. On Linux, SteamCMD and RimWorld are launched through ```steam-run``` to provide the required FHS environment. A small layout patch fixes overlapping texture comparison controls in narrow windows.

Successfully built on x86_64-linux and aarch64-darwin, with 1,022 and 903 upstream tests passing respectively. The 19 additional Darwin test exclusions account for AppKit's main-thread requirement, a platform-specific keyboard shortcut and a timing-sensitive assertion.

- [RimStack 1.2.0 release notes](https://github.com/TheForgotten69/RimStack/releases/tag/v1.2.0)
- [RimStack 1.2.1 release notes](https://github.com/TheForgotten69/RimStack/releases/tag/v1.2.1)
- [Successful aarch64-darwin build and test run](https://github.com/neolouker/nixpkgs-review-gha/actions/runs/49143597423)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605222
base-commit: 51fcc64a7c708a231e1d02d7a8251316b805ba2b
