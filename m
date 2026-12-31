From: "nulvox" <nulvox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.msi-ec: 0-unstable-2026-08-02 -> 0-unstable-2026-12-15
Date: Thu, 31 Dec 2026 07:32:02 +0000
Message-ID: <609733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609733
X-GitHub-Login: nulvox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231073202.3EH1AFS0eun79fdROQPfdj1s-lZ1vOlYjEXcIPWyerY@z>

Update the MSI EC kernel module to upstream version 0.19 ([revision 92102fc](https://github.com/MControlSuite/msi-ec/commit/92102fc149707bc918cd9935eb80aca65c8310d6)). The update includes period-derived fan RPM reporting and expanded laptop support.
- Update the source to the canonical MControlSuite/msi-ec repository.
- Retain the existing Kbuild Makefile integration patch.
- Remove the obsolete kernel-string-choices.patch: Linux 6.5, the package's declared minimum supported kernel, already provides the required header and helper.
- Preserve the existing kernel minimum, supported platforms and maintainer.
Compatibility note: The fan-speed attributes now report estimated RPM rather than raw fan reference values.

Upstream: https://github.com/MControlSuite/msi-ec/compare/050d4394a6747ebd106ae2f8ddb3a4eebe7c700f...92102fc149707bc918cd9935eb80aca65c8310d6

Related: #499521, #498608

Assisted-by: ChatGPT Codex (OpenAI; GPT-6.2-Astra) — package diff, build verification scripts

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] i686-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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

## Build matrix

| Architecture | Kernel | Result |
|---|---|---|
| x86_64-linux | 6.6.167 | Pass |
| x86_64-linux | 6.12.124 | Pass |
| x86_64-linux | 6.18.71 | Pass |
| x86_64-linux | 7.3.11 | Pass |
| x86_64-linux | 7.4.0 | Pass |
| x86_64-linux | 7.3.11-zen1 | Pass |
| x86_64-linux | 6.18.69-xanmod2 | Pass |
| x86_64-linux | 7.3.10-xanmod2 | Pass |
| i686-linux | 6.6.167 | Kernel compilation blocked: `cpufreq-nforce2.c:376` (incompatible exit callback) |
| i686-linux | 6.12.124, 6.18.71, 7.3.11, 7.4 | Kbuild blocked: missing `arch/x86/Makefile_32.cpu` |
| i686-linux | 7.3.11-zen1, 6.18.69-xanmod2, 7.3.10-xanmod2 | Kernel configuration blocked: `RCU_FANOUT=64` (maximum 32) |

| Architecture | Built | Blocked before MSI EC compilation |
|---|---:|---:|
| x86_64-linux | 8/8 | 0/8 |
| i686-linux | 0/8 | 8/8 |

[nixpkgs-review: 8 packages built](https://github.com/NixOS/nixpkgs/pull/609733#issuecomment-8248161209)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609733
base-commit: 4b0c9d97a80e7f2b77b09b974e8c5786f2ad193e
