From: "mfairley" <mfairley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fleet: 4.92.1 -> 4.96.1
Date: Thu, 24 Dec 2026 02:02:32 +0000
Message-ID: <606741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606741
X-GitHub-Login: mfairley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `fleet` and `fleetctl` from `4.92.1` to `4.96.1` as an intermediary step before #605289 (`5.x`), and request backporting to `release-26.11`.

Fleet 5.0.0 replaced Fleet 4 database migrations with a single baseline migration, so `fleet prepare db` refuses databases older than Fleet 4.95.0 (see [Fleet 5.0.0 upgrade notes](https://fleetdm.com/releases/fleet-5-0-0#before-you-upgrade)). Updating to `4.96.1` and backporting to `release-26.11` provides a clean upgrade path before `5.x` lands on `master`.

Also runs `yarn generate:osquery-sql-parser` in `frontend`'s `preBuild`, which upstream now requires for frontend builds because the generated parser file is gitignored.

Kept minimal to ensure a clean cherry-pick onto `release-26.11`.

Diff: https://github.com/fleetdm/fleet/compare/fleet-v4.92.1...fleet-v4.96.1

Changelog: https://github.com/fleetdm/fleet/releases/tag/fleet-v4.96.1

cc @LeSuisse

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
GitHub: https://github.com/NixOS/nixpkgs/pull/606741
base-commit: 617973accf284d04b1afde60d1215c476d595deb
