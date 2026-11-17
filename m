From: "tcoenraad" <tcoenraad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] pgbackrest: 2.58.0 -> 2.60.2
Date: Tue, 17 Nov 2026 08:06:37 +0000
Message-ID: <589381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589381
X-GitHub-Login: tcoenraad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117080637.8VHX7Qz0SIBpdBB1Tfd8B_2ghppzkqoIvVzIQZgok10@z>

## Summary

Bumps pgbackrest from 2.58.0 to 2.60.1.

Upstream changelog: https://github.com/pgbackrest/pgbackrest/releases/tag/release%2F2.60.1

Build fixes required for 2.59+/2.60.x:

- 2.59.0 added an optional libsystemd dependency (sd_notify). The nixpkgs meson hook enables auto features by default, so `systemdLibs` is added to `buildInputs` on Linux and `-Dlibsystemd=disabled` is passed on other platforms (libsystemd does not exist there, e.g. macOS).
- The source tree now ships a top-level `build/` directory. With meson's default build dir inside the source tree, meson 1.12 mis-resolves the `../../..` paths in `depend_files` (ninja: `build/config.yaml ... missing and no known rule to make it`), so `mesonBuildDir = "../build"` is used.
- The `build.py` code generator now imports PyYAML, provided via `python3.withPackages (ps: [ ps.pyyaml ])`.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) — see disclosure below.
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files: `result/bin/pgbackrest --version` prints `pgBackRest 2.60.1`
  - [ ] Ran `nixpkgs-review` on this PR
  - [ ] Package tests at `passthru.tests`
  - [ ] NixOS tests in nixos/tests (`nixosTests.pgbackrest`) — left to CI
  - [ ] Tests in lib/tests or pkgs/test
- [Nixpkgs Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes)
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes)
  - [ ] Module addition / update.

Notes: built and smoke-tested locally on aarch64-darwin (`nix build .#pgbackrest`); x86_64-linux/aarch64-linux builds and the NixOS test are expected to run in CI. cc @zaninime (maintainer).

Disclosure: this change was prepared with assistance from Mistral Vibe (AI coding agent) and reviewed by @tcoenraad before submission.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589381
base-commit: 41f041d4bb7def2784dc15e3ec6bf55a4c97e265
