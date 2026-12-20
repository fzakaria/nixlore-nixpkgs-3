From: "swsammy" <swsammy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] brave, brave-origin: stop exporting LD_LIBRARY_PATH
Date: Sun, 20 Dec 2026 11:14:31 +0000
Message-ID: <605029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605029
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem
On NixOS 26.05 (glibc 2.42) running `brave` from nixos-unstable (glibc 2.44), clicking an external protocol link (e.g. a magnet link) silently fails after accepting the prompt.

    kde-open: .../glibc-2.42/lib/libc.so.6: version `GLIBC_2.43' not found (required by .../glib-2.90.1/lib/libglib-2.0.so.0)

With this change, the link opens in the configured handler normally.

## Change
- Remove `--prefix LD_LIBRARY_PATH` from the wrapper (the main binary already has the same paths in its `RUNPATH`).
- Patch `RUNPATH` onto the bundled `dlopen`'d `.so` plugins that had none.
- When `plasmaSupport` is enabled, add `libstdc++.so.6` via `patchelf --add-needed` on the main binary so the host Mesa driver doesn't load an older `libstdc++` first and break the KDE platform theme (`GLIBCXX_3.4.35` missing).

## Scope
Linux only (`brave` and `brave-origin`). `PATH` and `QT_PLUGIN_PATH` remain in the wrapper; other packages exporting `LD_LIBRARY_PATH` are untouched. Related: #160923.

## Verification
Built and tested on `x86_64-linux` (`brave`, plus `brave-origin` in default, `vulkanSupport`, and `plasmaSupport` variants) in a nested Plasma Wayland session on a 26.05 host, plus clicked a real magnet link into qBittorrent:
- External protocol links open their handler in all patched variants (failed with the glibc error in unpatched builds).
- Loaded libraries (`LD_DEBUG=libs`), H.264 VA-API decoding, WebGPU adapter, and audio output detection match unpatched builds.

Not tested: `aarch64-linux`

**AI disclosure:** Claude Code (Claude Opus 5.5) assisted with investigating the bug, writing the patch, and running tests.

## Things done
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605029
base-commit: 83e3c6ff55a4517aae36264ccffd1144bf61cf85
