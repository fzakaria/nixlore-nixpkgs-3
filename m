From: "devmobasa" <devmobasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] wayscriber: 0.9.21 -> 0.9.33, add devmobasa and PerchunPak as maintainers
Date: Tue, 03 Nov 2026 18:29:42 +0000
Message-ID: <582779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582779
X-GitHub-Login: devmobasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103182942.T1Zbvh5f2C9X_vpPd4RUJm7rEO6dhhrWShNwlTiG0nA@z>

Update Wayscriber from 0.9.21 to 0.9.33 and add `devmobasa` and `PerchunPak` to `meta.maintainers`.

[Release notes](https://github.com/devmobasa/wayscriber/releases/tag/v0.9.33).

Required build changes.

- Since 0.9.22, the default `toolbar-gtk` feature requires GTK4 and gtk4-layer-shell. Add those dependencies, Cairo, Wayland, and `wrapGAppsHook4`.
- Version 0.9.29 lowered `rust-version` to 1.99.0 to match nixpkgs, and fixed relaunches rejecting `.wayscriber-wrapped`.
- Version 0.9.33 is the latest upstream release, including `wayland-protocols-plasma` (pure Rust crate, no extra Nix system library needed).
- Install the desktop entry, systemd user unit, full icon set, and `config.example.toml`. The unit substitutes Nix store paths for its shell, binary, and `PATH` (`grim`, `slurp`, `wl-clipboard`). The changelog URL uses `v`-prefixed tags.
- Set `doCheck = false` because the test suite needs Poppler, `dbus-daemon`, `setsid`, installed fonts, and serial execution. Upstream CI runs the full suite.
- Add `devmobasa` (upstream maintainer) to `maintainers/maintainer-list.nix` and `meta.maintainers`, and add `PerchunPak` (already in `maintainers/maintainer-list.nix`) to `meta.maintainers` while keeping `leiserfg`.

Validation on `x86_64-linux` against `origin/master` (`affa21700f9d`) in `docker.io/nixos/nix:latest` (`--option sandbox false --option filter-syscalls false`).

- `nix-build lib/tests/maintainers.nix --no-out-link` passed (`checked-maintainers-success`).
- `nixfmt --check pkgs/by-name/wa/wayscriber/package.nix` passed.
- `nix-build -A wayscriber --no-out-link` succeeded (`/nix/store/f1zm79m9h45ya99scp5qir5jhnv98wn4-wayscriber-0.9.33`).
- `wayscriber --version` printed `wayscriber 0.9.33`.
- Verified `bin/wayscriber` and `.wayscriber-wrapped`, `share/applications/wayscriber.desktop`, `lib/systemd/user -> ../../share/systemd/user`, `share/doc/wayscriber/config.example.toml`, and substituted paths in `wayscriber.service`.

`aarch64-linux` remains untested. `wayscriber` is Linux-only, so `aarch64-darwin` was not tested. Earlier NixOS VM checks under Sway were run against `0.9.29`; they were not re-run for `0.9.33`.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform.
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable.
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update - when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition - when adding a new NixOS module.
  - [ ] Module update - when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582779
base-commit: ebab8c9a6e6715703c10b74f01ecd8e22ee8bf24
