From: "telometto" <telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rustdesk-flutter: enable DRM capture on Linux, libdrmtap: init at 0.6.1
Date: Wed, 09 Sep 2026 20:40:55 +0000
Message-ID: <561724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561724
X-GitHub-Login: telometto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260909204055.Z40J8wLEY7ZUMB3m1YHsjhj8FXBBfvdAc7d3XG5QCrc@z>

## Overview
Given that unattended remote access on Wayland has been a showstopper for quite some time, especially access to the login screen, this implementation enables RustDesk users to remotely access a device even after - for example - the system comes back online after a power outage.

### Requirements:
- `allow-drm-capture` in RustDesk's settings or the `RUSTDESK_DRM_CAPTURE=Y` env var applied to the service needs to be enabled in order to be able to use unattended access
- The RustDesk service must be configured and running
- Display wake is enabled by default, whereas DRM capture is disabled by default

### Key changes:
- Uses upstream's `drm` and `drm-wake` features directly in `rustdesk-flutter`
- Introduces `libdrmtap` 0.6.1 as a standalone dependency, matching RustDesk 1.5.5's upstream pin
  - The privileged helper is disabled due to RustDesk handling capture through its own service
- Ensures that RustDesk looks for `libdrmtap` in the Nix store
- The wrapper re-entry restores the required runtime environment after `sudo` clears certain env vars upon switching users
- Ensures that required dependencies are available at runtime
- Includes a patch to recognise Plasma Login Manager, in addition to SDDM and GDM
- Tests that RustDesk correctly distinguishes login screens from ordinary desktop sessions, while respecting DRM opt-in
- NixOS module support is handled separately (#598289)

---

### Upstream sources:
- [RustDesk 1.5.5](https://github.com/rustdesk/rustdesk/releases/tag/1.5.5)
- [RustDesk 1.5.5 (build configuration)](https://github.com/rustdesk/rustdesk/blob/1.5.5/build.py)
- [libdrmtap 0.6.1](https://github.com/rustdesk-org/libdrmtap/tree/12600215d37ae66417a8dcef1e56c01ccf2933ac) pin

### Testing:
#### Current implementation
- Both packages built successfully on `x86_64-linux`
- All 16 `libdrmtap` unit tests passed
- RustDesk's package version test passed
- RustDesk's installation checks passed
- RustDesk's greeter regression test passed, covering Plasma Login Manager, SDDM, ordinary Wayland sessions, disabled DRM capture, and X11
- `nixpkgs-review`: see below
- Manually tested on KDE Plasma 6 (SDDM and PLM, Wayland, AMD RX 6800):
  - [x] Unattended access after a cold boot
  - [x] Login screen access (video, keyboard and pointer)
  - [x] Remote login to the desktop
  - [x] Session transitions between the greeter and desktop
  - [x] Lock-screen access and remote unlocking
  - [x] Reconnection after logout
  - [x] Reconnection after restarting `rustdesk.service`
  - [x] Remote display wake
  - [x] Unattended access after reboot
  - [ ] DRM capture opt-in behaviour with DRM disabled

#### Previous implementation
- Manually tested the previous implementation on KDE Plasma 6 (Wayland, SDDM, AMD RX6800)
- Tested (and working):
  - Launching the GUI
  - Elevating settings
  - Login screen access after reboot
  - Lock-screen access
  - Display wake

#### Untested
- Plasma Login Manager access
- Session transition between the login screen and desktop
- E2E verification of the current implementation

### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561724 --tests`
Commit: `68385355d55c07977e81400c9d237bd949313cdf`

---

### `x86_64-linux`

  ✅ 2 tests built:

- rustdesk-flutter.tests.greeter
- rustdesk-flutter.tests.version

  ✅ 2 packages built:

- libdrmtap
- rustdesk-flutter

### Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561724
base-commit: 6de8ffa7d471dd3da336362f19b5a296dee6a4bc
