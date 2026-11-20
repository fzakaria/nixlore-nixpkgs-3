From: "gerrydoro" <gerrydoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] pcp: init at 7.2.2, NixOS module and tests
Date: Fri, 20 Nov 2026 00:05:36 +0000
Message-ID: <590676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590676
X-GitHub-Login: gerrydoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120000536.haD_EIVttajB8iY-IUkNLpFYwesaXC0Tbg_ADWSqpaM@z>

## Overview

This PR adds [Performance Co-Pilot (PCP)](https://pcp.io), a system performance monitoring toolkit from the Linux Foundation. PCP provides a framework for collecting, archiving, and analyzing system-level performance metrics.

This is an update of the previously stale PR #495646, rebased to current master and updated to the latest stable release 7.2.2 (November 2026).

**Package** (`pkgs/by-name/pc/pcp/package.nix`):
- Builds from upstream 7.2.2 tag (upstream now tags releases consistently)
- Feature flags: `withSystemd`, `withPfm`, `withBpf` (default off to avoid LLVM closure), `withSnmp`
- Three outputs: `out`, `man`, `doc`
- Five patches for Nix/NixOS compatibility:
  1. GNUmakefile ownership flags and tmpfiles.d path
  2. Python libpcp ctypes library discovery
  3. Python pmapi no-reconnect fix (prevents IPC version table corruption)
  4. Shell portable pwd detection
  5. Perl install path fix for absolute prefixes
- Removes previously removed/archived `pcp` alias (different project)

**NixOS module** (`nixos/modules/services/monitoring/pcp.nix`):
- `services.pcp.enable` with presets: `standalone` (full suite), `minimal` (pmcd only), `custom`
- Four services: pmcd (collector daemon), pmlogger (archive logger), pmie (inference engine), pmproxy (REST API gateway)
- Daily maintenance timers for pmlogger and pmie
- Configurable PMDA registration, firewall rules, IP filtering, and systemd hardening
- BCC PMDA support with appropriate capability grants

**NixOS test** (`nixos/tests/pcp.nix`):
- Starts pmcd and pmproxy, verifies ports 44321/44322, queries kernel metrics via `pminfo`

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

> Co-Authored-By: OpenCode (Nemotron 3 Ultra) <noreply@opencode.ai>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590676
base-commit: 471c4206aa94b4e64d02031d48f18e9e740ca646
