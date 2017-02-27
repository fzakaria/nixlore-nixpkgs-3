From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/28] Organize KDE packages correctly
Date: Mon, 27 Feb 2017 14:20:31 +0000
Message-ID: <23239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23239
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem

Fixes #23041: KDE 5 does not exist.

### Solution

- Split the top-level package set `kde5` up into `kdeFrameworks`, `kdeApplications`, and `plasma5`.
- Rename the desktop environment from `kde5` to `plasma5`.
- Separate packages that are part of Qt 5 (`qt5`) from libraries that only depend on it (`libsForQt5`).
- Make libraries from `kdeApplications` and `plasma5` available in `libsForQt5` alongside libraries from `kdeFrameworks`.
- Make user-facing KDE applications available at top-level.
- Update the documentation for Qt 5 and KDE.
- Remove the Qt dependency from KDE build tools that do not actually require it.
- Fix several Qt-based packages that were not importing dependencies correctly.
- Update `qt5` to point at `qt57`. (It should always be the latest version.)

### Testing

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23239
base-commit: 6018cf4a692b5e12e433cc332f8d8f79ccd57ba1
