From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] renode: add python3 to the renode-test wrapper PATH
Date: Thu, 31 Dec 2026 11:41:36 +0000
Message-ID: <609795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609795
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`renode-test` runs `tests/run_tests.py` with `python3` from `PATH`. The wrapper sets only `PYTHONPATH`, so without python3 in the user environment the script stops:
```
.../lib/renode/renode-test: line 12: python3: command not found
```
This adds `python313Packages.python` (the interpreter that `pythonLibs` is built for) to the wrapper `PATH`. The change applies to `renode` and `renode-unstable` (`renode.overrideAttrs`).

This touches `pkgs/by-name/re/renode/package.nix`, the same file as #600942. The diff is only the `makeWrapper` `PATH` line, so a rebase is easy.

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

Tested on x86_64-linux only, for `renode` 1.17.1 and `renode-unstable` 1.17.1-unstable-2026-12-30, with `env -i HOME=$tmp PATH=<coreutils>/bin` (no python3 on `PATH`):
- `renode-test --help` prints the `run_tests.py` usage, exit code 0.
- `renode-test smoke.robot` runs a minimal Robot test and prints `Tests finished successfully :)`, exit code 0:
```robot
*** Test Cases ***
Should Create Machine And Load Peripheral
    Execute Command          mach create
    Execute Command          machine LoadPlatformDescriptionFromString "uart: UART.PL011 @ sysbus 0x1000"
    ${p}=  Execute Command   peripherals
    Should Contain           ${p}    uart
```
AI use: Claude Code (claude-opus-5-5) found the problem during the #609760 package check, wrote the fix, built and tested both packages, and wrote this description. I reviewed the result.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/609795
base-commit: 8f8c863f709180757a5eb84a0eb7cbdcc75abe22
