From: "fraggerfox" <fraggerfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] zitadel: 2.71.7 -> 4.23.2
Date: Thu, 31 Dec 2026 20:53:38 +0000
Message-ID: <609953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609953
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231205338.TNv7BjnGt3Puehl7m9kqbgpfWRsbDmDKuqFF6EQiMIo@z>

The current `zitadel` package is outdated and behind by a couple of major versions.

This PR updates the package to the latest, to revive the package and to address the security issues.

The PR is based on work done by @dbalan (https://github.com/dbalan/nixpkgs/tree/zitadel-4.20.3) / @byteflavour  and the original PR from @polyfloyd.

> NOTE: This PR forces the new version to be version `4`. Upstream does not provide a direct migration pathway from `2.71.7` to `4`.

## What this PR adds?

- Migration pathway for users of `2.71.7`.
  - Adds an upgrade warning.
  - Tested in a NixOS VM on x86_64-linux with PostgreSQL 17 (without the patch the migration fails).
- `zitadel-login` package to support Login V2 (new instances use this by default). Shipped separately by [upstream](https://github.com/zitadel/zitadel/blob/main/apps/login/Dockerfile).
  - The application is not useful without the UI part.
  - I am also happy to split the PR into two if needed.
- Adds `services.zitadel.login.*`.
- Add tests and NixOS tests.

## Changes and Fixes

Changelogs:
- https://github.com/zitadel/zitadel/releases/tag/v3.0.0
- https://github.com/zitadel/zitadel/releases/tag/v4.0.0
- https://github.com/zitadel/zitadel/releases/tag/v4.23.2
- https://github.com/zitadel/zitadel/security/advisories

Issues addressed:
- Fixes #431585
- Fixes #494758
- Fixes #494759
- Fixes #494760
- Fixes #497795
- Fixes #497797
- Fixes #497800
- Fixes #497806
- Fixes #502614
- Fixes #520514
- Fixes #542115
- Fixes #547546
- Fixes #563479
- Fixes #570425
- Fixes #580843
- Fixes #596646
- Fixes #596648

Supersedes
- #602551 (@polyfloyd)

Earlier attempts:
- #561044 (@byteflavour)
- #448518

Removes the marker added in
- #602813

Touches the same module as
- #496320

Upstream, for the vendored patch:
- zitadel/zitadel#13039
- zitadel/zitadel#13040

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
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [x] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/609953
base-commit: 264dfb47dc324434b196d7605d5fd50cfe2e9bed
