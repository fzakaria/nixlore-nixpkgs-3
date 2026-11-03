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
Message-ID: <20261103182942.l2d72zl-AGJkFyclGN5gMuZgIybLwQ-05dHWTzgJHOM@z>

Update Wayscriber from 0.9.21 to 0.9.33 and add `devmobasa` and `PerchunPak` to `meta.maintainers`.

[Release notes](https://github.com/devmobasa/wayscriber/releases/tag/v0.9.33).

Changes

- Dependencies: Added wrapGAppsHook4, cairo, gtk4, gtk4-layer-shell and wayland. The default toolbar-gtk needs them since 0.9.22.
- Rust: Since 0.9.29, upstream needs only Rust 1.99.0 or newer. Upstream also fixed relaunching through .wayscriber-wrapped.
- Update check: Built with WAYSCRIBER_NO_UPDATE_CHECK=1, so the program never checks online for updates.
- Runtime tools: grim, slurp and wl-clipboard are added to PATH through the wrapper.
- Installed files:
  - The desktop entry, copied as-is.
  - The systemd user service. Its Nix store paths and NixOS PATH are filled in.
  - PNG icons (16–128 px, in apps and status) and the SVG icons.
  - config.example.toml is not installed.
- Tests: Turned off (doCheck = false). They need Poppler, dbus-daemon, setsid, fonts and a serial run, so they run in upstream CI.
- Metadata: The changelog link uses the v tag. Added devmobasa (the upstream author) as a maintainer. Maintainers are now leiserfg, devmobasa and PerchunPak.

Testing

- Built on x86_64-linux in the nixos/nix:latest container with the sandbox off.
- wayscriber --version prints wayscriber 0.9.33.
- Checked the update-check flag in the .drv, the wrapper's PATH and the installed service file. Also checked that share/doc/wayscriber isn't present.
- Ran nixfmt --check on package.nix and the maintainer-list test.
- I haven't tested 0.9.33 in a NixOS VM yet.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582779
base-commit: 954fca59396ad2e9df163f52b42c90fb574aaae6
