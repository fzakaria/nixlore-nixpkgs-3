From: "huaxel" <huaxel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] trufflehog: only inject --no-update in wrapper when absent
Date: Mon, 21 Dec 2026 13:46:15 +0000
Message-ID: <605546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605546
X-GitHub-Login: huaxel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221134615.MzsW_Vge0_1kA10Hhn8WSG1az7YTZGyyJ9g1BULWJpM@z>

Fixes #597907.

Replaces `--add-flags --no-update` with a `makeWrapper --run` hook (per `@sarcasticadmin` in #598500) that prepends `--no-update` only when neither `--no-update` nor `--no-no-update` appears before `--`, avoiding `kingpin`'s duplicate-flag error while keeping `overseer` self-updates disabled. Extends `postInstallCheck` to cover default, pre-subcommand, and post-subcommand invocations.

Keeping the wrapper rather than dropping it: `3.100.2`'s `overseer` v1.2.9 no longer aborts on an unwritable binary, but with the fetcher enabled every run still copies the 125 MB binary into `$TMPDIR` on cross-filesystem stores and logs a non-JSON `[updater parent]` line to stderr.

Tested with `nix-build -A trufflehog --no-out-link` (`x86_64-linux`), `nixfmt --check`, and manual read-only `/nix/store` runs (clean stderr and `$TMPDIR`), including the issue's reproducer with `--no-update` both before and after the subcommand.

This PR was drafted with AI assistance (Mistral Vibe, DeepSeek V4.1 Flash) and reviewed and verified by me.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605546
base-commit: bde4ab8ff2078ef5c5c97ad3aedab5b5c49e8c97
