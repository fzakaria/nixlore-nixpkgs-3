From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] renode-unstable: 1.17.1-unstable-2026-12-23 -> 1.17.1-unstable-2026-12-30
Date: Thu, 31 Dec 2026 09:41:47 +0000
Message-ID: <609760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609760
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump renode-unstable to renode master a6cc48f34 (2026-12-30), 18 commits after 55dd4736f.

Diff: https://github.com/renode/renode/compare/55dd4736f080954593529ba3205814b7055b65dd...a6cc48f347f50293420d59c5b594096e0afca485

Changes are new and improved peripheral models and tests only. No build or runtime dependency changes. `deps.json` is unchanged after `update.sh`.
- New models: `EnSilica_TRNG`, `NPCX_MIWU`, `ArpResponder`; register stubs for `EM32F967_Encrypt`.
- Fixes and improvements: `USB_UART`, `NPCX_TWD`, `NPCX_Flash`, `ARM_EthosU85`, `CadenceGEM`, `Cadence_I2C`, `EthernetPhysicalLayer`; tlib Xtensa FP opcodes for ESP32/ESP32-S3.

`Miscellaneous.STM32C5_RCC`, which `renode-dts2repl` emits for `st,stm32c5-rcc` since #603594, is still available in this revision (it was already in 55dd4736f).

This change does not touch `renode/package.nix`, so it does not conflict with #600942.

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

Tested on x86_64-linux only:
- `renode --version` prints `build: 1.17.1-unstable-2026-12-30+gita6cc48f347f50293420d59c5b594096e0afca485`, runtime .NET 10.0.16.
- `renode-test --help` prints the `run_tests.py` usage (with `python3` on `PATH`).
- Headless run: `renode --console --disable-xwt --plain -e 'mach create; ...; peripherals; quit'` loads `Miscellaneous.STM32C5_RCC` (`variant: Variant.C55x`) and the new `Miscellaneous.EnSilica_TRNG`, lists them, and quits with exit code 0.

AI use: Claude Code (claude-opus-5-5) ran the update script, read the upstream diff, built and tested the package, and wrote this description. I reviewed the result.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/609760
base-commit: 8f1f534ea41bb6f1872646567a7c4cd2b0ac2fa0
