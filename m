From: "mfairley" <mfairley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fleet: 4.92.1 -> 5.0.1
Date: Mon, 21 Dec 2026 00:56:44 +0000
Message-ID: <605289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605289
X-GitHub-Login: mfairley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221005644.atCM_vjCrUeTAtqtu4n7eVyXh8rWpAvSs4fGxgAWV-U@z>

- Update fleet and fleetctl 4.92.1 -> 5.0.1. 
- Add mfairley as co-maintainer on fleet and fleetctl
- Add passthru.updateScript (nix-update-script with --version-regex and --subpackage frontend) so @r-ryantm / maintainers/scripts/update.nix can automatically update src, vendorHash, and frontend.yarnOfflineCache together (generic auto-updates stopped working once frontend was added). Tested end-to-end with maintainers/scripts/update.nix.
- Generate the osquery SQL parser before webpack (yarn generate:osquery-sql-parser in frontend's preBuild), which upstream now requires for frontend builds because the generated file is gitignored.
- Enable __structuredAttrs = true and strictDeps = true to modernize both derivations

Diff: https://github.com/fleetdm/fleet/compare/fleet-v4.92.1...fleet-v5.0.1

Changelog: https://github.com/fleetdm/fleet/releases/tag/fleet-v5.0.1

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605289
base-commit: 163af27aaa180fa02ef3febced81ae9e10a4db2d
