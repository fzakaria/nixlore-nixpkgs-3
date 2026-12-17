From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] renode-dts2repl: 0-unstable-2026-12-10 -> 0-unstable-2026-12-22
Date: Thu, 17 Dec 2026 09:03:39 +0000
Message-ID: <603594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603594
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217090339.Vl0IJIxC1I45u01_hzVtsgBrGA8GPypxbqIsHdwuxso@z>

Update renode-dts2repl to the latest upstream main commit, and fix the build on master.

The first commit sets `dontCheckPythonMetadata = true`. The package name is `renode-dts2repl`, but the Python project name is `dts2repl`, so `pythonMetadataCheckPhase` fails. The current master version (0-unstable-2026-12-10) fails the same way.

Upstream changes since 65c6103:
- models: `st,stm32c5-rcc` now maps to the Renode model `Miscellaneous.STM32C5_RCC` (before: a Python peripheral). This model was added to renode-infrastructure on 2026-12-18 and is not in the Renode versions in nixpkgs (`renode` 1.17.1, `renode-unstable` 2026-10-12). With them, `.repl` files generated for STM32C5 platforms fail to load: `Error E04: Could not resolve type: 'Miscellaneous.STM32C5_RCC'`.
- models: add `infineon,scb-uart` (`infineon,uart` deprecation), get address and interrupts from the parent node
- overlays: Andes A25/AX25 XIP flash, nRF54L15/nRF54LM20A CracenCore regression fix, PSoC4 HVMS IMO, MKE17Z9 OSC32_CR, MCXW236 secure ANACTRL and non-secure syscon mirror, STM32N6 RCC
- models: default number of MPU regions for Cortex-R8 cores
- `on_bus` -> `on_external_bus`: internal Python variable rename only, no change to `.repl` keywords

Changes: https://github.com/antmicro/dts2repl/compare/65c610379a9c...efa56e23a1d0

This PR was prepared with AI assistance (Claude Code). I reviewed the change, the upstream diff, and the test results. Tested on x86_64-linux only.

Package check: `dts2repl --help` runs, and a small Cortex-R8 DTS (GICv1, SRAM, NS16550, STM32C5 RCC) converts to a `.repl` with `numberOfMPURegions: 16` and `Miscellaneous.STM32C5_RCC`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/603594
base-commit: 93d7a3f2aaf9eeb19c6f6ce3667d73e658d34b4b
