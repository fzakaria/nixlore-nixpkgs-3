From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Fri, 01 Jun 2018 16:34:15 +0000
Message-ID: <41365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please, let's merge this progress.
I gathered information and would open new pull request on new work.

###### Motivation for this change

- [x] Number of projects support Meson builds.
  This would make Hydra rebuilds faster for this packages.

- [x] Also doing version updates on these packages.

- [x] Light linting of this packages

- [x] Since  many of these packages are under GNOME umbrella - migrating them to use fresh GNOME GitLab.

### Packages
- [x] `at-spi2-atk` (GNOME)
  - [x] Meson build
  - [x] updateScript hook
- [x] `at-spi2-core` (GNOME)
  - [x] Meson build
  - [x] 2.26.2 -> 2.28.0
  - [x] updateScript hook
- [x] `clutter-gtk` (GNOME)
  - [x] Meson build
- [x] `fribidi`
  - [x] 0.19.7 -> 1.0.3
  - [x] Made bug report to fix meson build: https://github.com/fribidi/fribidi/issues/79
  - [x] Meson build (disabled documentation generation)
---
#### Notes on encountered bugs
- [ ] `gnome-logs` (GNOME)
  - [ ] Can not find `meson.build` with `fetchurl`
  - [ ] Upon migration on GitLab AND Meson:
  ```
  Running custom install script '/usr/bin/env python3 /build/source/meson_post_install.py'
  Failed to run install script '/usr/bin/env python3 /build/source/meson_post_install.py'
  FAILED: meson-install
  /nix/store/yshj6nmgf5zl9yyhw9qxdjkfmz0k1ijh-python3-3.6.5/bin/python3.6m /nix/store  /ayjq6cvqm0a3yd615ksv3va2a455vq5b-meson-0.46.1/bin/meson --internal install /build/source/build/meson-private/install.dat
  ninja: build stopped: subcommand failed.
  ```
- [ ] `gnome-nettool` (GNOME)
  - [ ] Meson build not seen stable release
- [ ] `grilo` (GNOME)
  - [ ] Can not find `meson.build` with `fetchurl`
  - [x] Made bugreport: https://gitlab.gnome.org/GNOME/grilo/issues/4
- [ ] `pango`
  - [ ] Can not find `meson.build` with `fetchurl`
- [ ] `gnome3.gtk`
  - [ ] Can not find `meson.build` with `fetchurl`

#### For later work
- [ ] `grilo-plugins` (GNOME)
- [ ] `hexchat`
- [ ] `intel-gpu-tools`
- [ ] `jsoncpp`
- [ ] `libdrm`
- [ ] `libmediaart` (GNOME)
- [ ] `mesa`
- [ ] `mpc`
- [ ] `orc`
- [ ] `rofi`
- [ ] `seahorse` (GNOME)

###### Things done

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41365
base-commit: 4b391934e965f7ecc1022150377160f50b40aec8
