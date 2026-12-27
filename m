From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rio: 0.5.32 -> 0.6.0
Date: Sun, 27 Dec 2026 09:37:34 +0000
Message-ID: <607973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607973
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227093734.oguRIFB9ykmwR-Dqx0lfuUGADMKFv_27UDMvcoe_GSM@z>

Changelog: https://github.com/raphamorim/rio/blob/v0.6.0/CHANGELOG.md

- `rio: 0.5.32 -> 0.6.0`. 0.6.0 adds tests that expect `~` to resolve to a directory that exists, so the check phase now sets `HOME` to a temporary directory.
- `rio: run the context tests again`. Upstream fixed the SIGHUP to PID 1 in raphamorim/rio#1842 (supersedes raphamorim/rio#1812), so the `checkFlags` workaround is not necessary now. All 314 `rioterm` tests pass in the sandbox.

Notes for users: no config keys were removed. New defaults: off-screen scrollback is compressed (`scrollback-compression = false` disables it), and Rio asks before it pastes text with line breaks (`paste-protection = false` disables it). The breaking API changes apply only to `rio-vt` and librio embedders, which nixpkgs does not package. The MSRV is now Rust 1.100.0, so this is not a candidate for a release-26.11 backport (rustc 1.99 there).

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
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Tested on x86_64-linux only:

- `rio --version` prints `rioterm 0.6.0`. `rio --help` runs.
- `xvfb-run rio` (Mesa software Vulkan) starts and runs until a 20 s timeout with no panic.
- `passthru.tests` pass: `testVersion` and `nixosTests.terminal-emulators.rio`.

AI use: I prepared this change with Claude Code (claude-opus-5-5): the version bump, the check-phase fix, the changelog review and this description. I reviewed the result.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/607973
base-commit: 798795d87e702814d8ecb1305c57ff9a155edd41
