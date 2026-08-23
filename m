From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/caelestia-shell: init module
Date: Sun, 23 Aug 2026 19:24:55 +0000
Message-ID: <555829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555829
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260823192455.DCl3GXpE-vHKkMZUMUP92pWJeaAyIX5VXVqL47izCOY@z>

Adds `programs.caelestia-shell`, a NixOS module that aims to provide the full Caelestia mini-desktop out of the box.

Caelestia upstream is Arch-first, so this module wires its shell and services natively for NixOS.
The defaults are unopinionated: every service uses `lib.mkDefault`, `recommendedServices.enable` turns off the recommended stack, and `systemd.enable` is opt-in.

For the complete Caelestia experience, use it with https://github.com/caelestia-dots/caelestia.

What it does:
- Installs the shell, CLI, fonts, cursor/icon themes, clipboard tools, and Qt/GTK integration.
- Configures the Polkit agent, XDG portals, cursor/icons, and optional shell/resizer systemd user services.
- Can enable recommended services: Hyprland + UWSM, NetworkManager, Bluetooth, I2C, Power Profiles Daemon, GeoClue2, GPU Screen Recorder.
- Fingerprint and face auth work with `fprintd`, Howdy, and out-of-tree Visage packages. The shell service `PATH` includes `/run/current-system/sw`, matching Caelestia's PAM module lookup path. Add runtime packages not in nixpkgs with `extraPackages`.

On Arch, `caelestia update` updates both the system and the dotfiles. On NixOS, rebuild the system to update the shell and packages, and update the dotfiles separately: `caelestia update` updates them while skipping package management off Arch (requires `git`), or manage them with git or Home Manager.

Tested on x86_64-linux with Hyprland/UWSM, including `services.fprintd`, `services.howdy`, and `extraPackages`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/555829
base-commit: 83e3c6ff55a4517aae36264ccffd1144bf61cf85
