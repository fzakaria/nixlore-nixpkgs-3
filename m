From: "CorvetteCole" <CorvetteCole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] code-cursor: 3.27.22 -> 3.35.4
Date: Thu, 17 Dec 2026 05:56:55 +0000
Message-ID: <603519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603519
X-GitHub-Login: CorvetteCole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217055655.tfPIpZmS0Gvl2h-oKeYphD_T2A93kl6M70gA3gDkCAw@z>

## Summary

Updates `code-cursor` from 3.27.22 to 3.35.4.

A plain version bump no longer builds (see #600405). Two upstream changes had to be handled in the package:

- Since 3.30, Cursor ships its bundled ripgrep at `resources/app/node_modules/@cursor/ripgrep-<platform>/bin/rg` instead of `@vscode/ripgrep/bin/rg`, and `@vscode/ripgrep` now resolves `rgPath` to the new location. `buildVscode`'s `postPatch` failed with `rm: cannot remove 'resources/app/node_modules/@vscode/ripgrep/bin/rg': No such file or directory`. This PR puts a placeholder at the old path so that step succeeds, then applies the same treatment to the real binary at the new path: replaced with nixpkgs' `ripgrep` on Linux, marked executable on Darwin.
- The macOS DMG now contains `Grok Build.app` instead of `Cursor.app`, so `sourceRoot` is updated on Darwin. `buildVscode` still installs it as `Applications/Cursor.app`.

`sources.json` was regenerated with the package's `update.sh`.

Changelog: https://cursor.com/changelog

Resolves #600405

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
GitHub: https://github.com/NixOS/nixpkgs/pull/603519
base-commit: 0098018506905fbc53b003e43c5e90624ccff5bc
