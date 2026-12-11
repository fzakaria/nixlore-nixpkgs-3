From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] renode-bin, renode-unstable-bin: remove
Date: Fri, 11 Dec 2026 01:45:29 +0000
Message-ID: <600583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600583
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211014529.qOZ09D_EcN6JMNyHgAYCpK2eSIp-QwJVjTKQaYMYxp8@z>

Remove the prebuilt `renode-bin` and `renode-unstable-bin` packages. The source builds `renode` and `renode-unstable` support aarch64-linux in addition to x86_64-linux, and do not need the autoPatchelf and robotframework workarounds of the prebuilt tarballs.

The old names are kept as `warnAlias` entries that point to the source builds, and a 27.05 release note announces the removal.

It also bumps `renode-unstable` to 1.17.1-unstable-2026-12-23 (renode/renode@55dd473), past the 2026-12-10 snapshot of `renode-unstable-bin`, so the alias does not move users to an older snapshot. This snapshot has the `Miscellaneous.STM32C5_RCC` model that renode-dts2repl uses since #603594; I checked that renode-unstable loads a dts2repl-generated STM32C5 `.repl`. It also sets `pos` so nixpkgs-update finds the file.

This change is not for backport: it is not backwards-compatible, so 26.11 keeps both `-bin` packages.

Only tested on x86_64-linux.

AI use: this change was prepared with Claude Code (claude-opus-5-5) and reviewed by me.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/600583
base-commit: 6ada463490b924b7d9dd622bb63aaa01699f2b4f
