From: "SJ-Fang23" <SJ-Fang23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] wechat-uos: 4.1.1.7 -> 4.1.13.23
Date: Mon, 09 Nov 2026 14:18:08 +0000
Message-ID: <585494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585494
X-GitHub-Login: SJ-Fang23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109141808.C2Vk9pSoXF80oA36AW44-S0fU-skx1szKoLj2k7GsnE@z>

## Description of changes

- Fix `update.sh` so it writes `sources.nix` next to itself. `maintainers/scripts/update.nix` (and @r-ryantm) invoke update scripts from the nixpkgs checkout root; the relative `cat >sources.nix` created an untracked file at the repository root, so nixpkgs-update aborted with `The diff was empty after rewrites.` and never opened an automatic update PR:
  https://nixpkgs-update-logs.nixos.org/wechat-uos/2026-10-29.log
- Update 4.1.1.7 -> 4.1.13.23. Upstream repository: https://pro-store-packages.uniontech.com/appstore/dists/eagle-pro/appstore/ (no public changelog available).
- Add native Wayland support, following `pkgs/by-name/we/wechat/linux.nix`: choose `QT_QPA_PLATFORM=wayland` + `QT_IM_MODULE=text-input-unstable-v3` when `WAYLAND_DISPLAY` or `XDG_SESSION_TYPE=wayland`, otherwise keep `xcb` + fcitx/ibus. Set `XKB_CONFIG_ROOT`/`XLOCALEDIR`, add the PipeWire/JACK runtime libraries used by the bundled media stack, and pass `--ozone-platform=wayland` to `WeChatAppEx` when `NIXOS_OZONE_WL` is set.

Resolves #584456.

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
  - [ ] [NixOS tests] in `nixos/tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## Tests

- `NIXPKGS_ALLOW_UNFREE=1 nix-build -A wechat-uos` succeeds on x86_64-linux.
- From the nixpkgs root, `NIXPKGS_ALLOW_UNFREE=1 nix-shell maintainers/scripts/update.nix --argstr package wechat-uos` now updates `sources.nix` (4.1.1.7 -> 4.1.13.23) instead of producing an empty diff. This is the regression test for the bot issue above.
- Launched `./result/bin/wechat-uos` on a Wayland session (niri): the login window opens and the process runs with `QT_QPA_PLATFORM=wayland` and `QT_IM_MODULE=text-input-unstable-v3`.
- Launched with `QT_QPA_PLATFORM=xcb`: the login window opens through XWayland; `QT_IM_MODULE=fcitx` is selected from `XMODIFIERS`.
- With `NIXOS_OZONE_WL=1`, `WeChatAppEx` receives `--ozone-platform=wayland`; the ANGLE/GLX errors observed without it disappear.
- Did not sign in to a WeChat account; only the login window was verified.
- The aarch64/loongarch64 hashes come from the upstream `Packages.gz`; those architectures were not built here.

## AI assistance

Used omp (deepseek/deepseek-flash) for root-cause analysis and drafting the patch. I reviewed and tested the result; the commits contain `Assisted-by:` trailers.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585494
base-commit: f09e43326ed89221e28405970a75f72ae994edb9
