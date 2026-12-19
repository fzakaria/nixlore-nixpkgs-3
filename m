From: "alsaghir" <alsaghir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] github-copilot-app: fix desktop filename to match app_id
Date: Sat, 19 Dec 2026 21:27:42 +0000
Message-ID: <604806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604806
X-GitHub-Login: alsaghir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219212742.9Ot455INglxI-37cA_HmDE4gP-vaSohKhisZ3Ys-QZg@z>

### Description

1. **Rename desktop file to match `app_id`:** The upstream `.deb` installs `share/applications/GitHub Copilot.desktop`, while the renamed executable and `StartupWMClass` are `github-copilot-app`. On Wayland (e.g. KWin 6), compositors look up `<app_id>.desktop` (`github-copilot-app.desktop`) directly and fall back to a generic icon when the filename does not match. Renaming the desktop file to `github-copilot-app.desktop` in the Linux `installPhase` fixes Wayland window and Alt+Tab icons without affecting Darwin builds.
2. **Add missing `libpulseaudio` buildInput:** Fixes an `autoPatchelfHook` build failure on `master` where `lib/GitHub Copilot/native-plugins/libgithub_app_linux_pulse_plugin.so` requires `libpulse.so.0` and `libpulse-simple.so.0` (also noticed in #592113).

cc @rachalaraj

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604806
base-commit: d91a1ac75a1cbfd9cd993a73e609c405935c6e2e
