From: "o-abreu" <o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tessen: 2.2.3 -> 2.3.0
Date: Mon, 28 Dec 2026 12:49:12 +0000
Message-ID: <608461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608461
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switches `tessen`'s source to a maintained fork and bumps 2.2.3 → 2.3.0.

**Why the source switch:** upstream ([git.sr.ht/~ayushnix/tessen](https://git.sr.ht/~ayushnix/tessen), also mirrored on codeberg and github) was [archived on 2025-05-01](https://git.sr.ht/~ayushnix/tessen/commit/bae2d1cc887fd84bb7dbfbdca8a9804e6a716490) with no possibility of upstream patches. The fork ([o-abreu/tessen](https://github.com/o-abreu/tessen)) carries the **preserved upstream history** (pushed from the Sourcehut clone, tags included) and continues maintenance — v2.3.0 is the first fork release ([release notes](https://github.com/o-abreu/tessen/releases/tag/v2.3.0)).

**What v2.3.0 adds:**

- **passage backend** (the age-based pass fork): backend auto-detection now covers `pass`, `gopass` and `passage`; passage files are listed as `.age` under `PASSAGE_DIR` (default `$HOME/.passage/store`), and `passage show`/`passage otp` share the pass interfaces. The detection order is unchanged (`pass` → `gopass` → `passage`), so nothing moves for pass/gopass users.
- **backend executable paths**: `-p/--pass` (and the `pass_backend` config key) now accept the path to a backend executable, e.g. `tessen -p /path/to/passage` — useful for wrapped or non-PATH installs.

**Packaging-time backend/dmenu choice (new override options):**

The programs wrapped into tessen's PATH are now selectable via callPackage overrides, since with auto-detection the wrap list should follow the user's setup:

- `passBackend` (default `pass` — unchanged closure): the store CLI to wrap, e.g. `pkgs.passage`; `null` wraps nothing (rely on the user's PATH or the `-p` flag).
- `dmenuBackend` (default `bemenu` — unchanged): e.g. `pkgs.fuzzel`; `null` wraps nothing.

Defaults keep today's closure and behavior byte-for-byte.

**Validation:** built all three variants and inspected their wrappers — default (bemenu + pass + wtype + wl-clipboard), `passBackend = pkgs.passage` (bemenu + passage + wtype + wl-clipboard), and both `null` (wtype + wl-clipboard only); `tessen -v` reports 2.3.0 and the man pages/completions install. The fork's end-to-end harness (stub dmenu/clipboard/backends) covered detection, the `-p` path flag, passage show/otp flows, and the pass regression path.

**Maintainer note:** I'm the fork's maintainer and happy to co-maintain the package here if useful; adding myself to the maintainer entry is already happening in #608192, so I left `monaaraj` untouched here to avoid ordering dependencies.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608461
base-commit: 203dae570aa7fb8a986fb85f8a8a1e917319ca8c
