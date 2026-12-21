From: "mfairley" <mfairley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildkite-cli: 3.54.2 -> 3.78.0
Date: Mon, 21 Dec 2026 00:56:41 +0000
Message-ID: <605288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605288
X-GitHub-Login: mfairley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221005641.ac3P5T3M6SZoTtrXh-DTaE3YWEKaHpJg4jgRJPlKlcE@z>

Update buildkite-cli from 3.54.2 -> 3.78.0 (supersedes #554507)

Add @mfairley to buildkite-cli maintainers

Fix tests introduced since 3.54.2 to run cleanly in the Nix sandbox:
- Exclude .buildkite (contains CI release tests requiring mise, which go test ./... normally ignores).
- Add python3 to nativeCheckInputs so the secret-migration bash test can run instead of being skipped.
- Skip TestOperationsMatchSchema (scans the repo root for *.graphql and hits Nix's generated vendor/ directory).
- Skip the new keyring credential-lock tests (they intentionally bypass HOME and read the OS account database home dir, which isn't a writable uid-owned directory in the Nix sandbox).
- Enable __structuredAttrs = true to align with current nixpkgs buildGoModule conventions.

Diff: https://github.com/buildkite/cli/compare/v3.54.2...v3.78.0

Changelog: https://github.com/buildkite/cli/releases/tag/v3.78.0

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
GitHub: https://github.com/NixOS/nixpkgs/pull/605288
base-commit: 163af27aaa180fa02ef3febced81ae9e10a4db2d
