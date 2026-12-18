From: "forkymcforkface" <forkymcforkface@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxKernel.packages.xpad-noone: 0-unstable-2024-01-10 -> 0-unstable-2026-12-18
Date: Fri, 18 Dec 2026 08:47:48 +0000
Message-ID: <604102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604102
X-GitHub-Login: forkymcforkface
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Switch `linuxKernel.packages.xpad-noone` upstream from `medusalix/xpad-noone` (unmaintained since Jan 2024) to `forkymcforkface/xpad-noone` (`0-unstable-2024-01-10` -> `0-unstable-2026-12-18`, rev `f5b82c75932dd99d5041e25b6de2a58d3cd2a076`).
- Since `hardware.xone.enable` enables `xpad-noone` by default (#396794), keeping it on a 2024 upstream misses mainline Xbox 360 device IDs, kernel compatibility fixes, and unlisted Xbox One controller blocking.
- `forkymcforkface/xpad-noone` tracks mainline Linux `xpad.c` via automated weekly sync PRs with older-kernel shims in `compat.h` and blocks unlisted Xbox One controllers after `XTYPE_UNKNOWN` detection (`537bfbe`). It is recommended by `dlundqvist/xone` and packaged by AUR, openSUSE, Solus, and Batocera.
- Drops the manual `ida_simple_xx` patch (already upstreamed in mainline `xpad.c`) and updates the `postPatch` Makefile substitution for `$(KVERSION)`.

Note: The NAR SRI `hash` was computed directly from the GitHub archive tarball; I have not run `nix-build` locally (authored from Windows), so review/OfBorg build verification is appreciated.

## Things done

- Built on platform(s):
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [ ] [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [pkgs/top-level/nixos-tests.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/nixos-tests.nix))
  - [ ] and/or [package tests](https://nixos.org/manual/nixpkgs/stable/#sec-package-tests)
  - [ ] or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests)
  - [ ] made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/stable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`.
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`).
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604102
base-commit: 65eb235809627158dade6996c6fe63d349355b14
