From: "plarpoon" <plarpoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [26.11] ps3-disc-dumper: 4.5.2 -> 4.6.0
Date: Sun, 20 Dec 2026 00:12:43 +0000
Message-ID: <604862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604862
X-GitHub-Login: plarpoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220001243.RwzLqy8gdTreelZCCpHrEJbUqNovHIWyTlh_-fynJ3Q@z>

Backport of #601509.

The three commits were cherry-picked with `git cherry-pick -x` and applied without conflicts. The package files are now identical to master.

Changelog: https://github.com/13xforever/ps3-disc-dumper/releases/tag/v4.6.0

This is a non-breaking update of a leaf package (nothing else depends on it). 4.6.0 is a stable release. The pre-releases before it were skipped on purpose (#585787).
Besides the version bump, #601509 switches the package from .NET 10 to .NET 11, which release-26.11 already has. It also adds a desktop entry and icon and enables the test suite. Detects the Blu-ray drive and PS3 disc, tested on 2026-12-20.

Tested on x86_64-linux (NixOS 26.11):
- builds from source, 4/4 tests pass (2 network tests disabled, same as master)
- the app starts and the main window loads
- desktop file passes `desktop-file-validate`

cc @gepbird @keenanweaver

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604862
base-commit: f151429ca73dfc086c6272215abe2599278baae2
