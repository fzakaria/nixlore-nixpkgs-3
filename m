From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/display-managers: treat COSMIC as a systemd-aware session
Date: Mon, 28 Dec 2026 17:31:57 +0000
Message-ID: <608590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608590
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228173157.q0IhpTuGVCF8xJqiW7z3gHqvSaUybFwUE02jIUbS5UA@z>

Assisted-by: Claude Code Opus 5.6

On this PR's branch
```
22:08:17.517692 cosmic-session[924]: got environmental variables from cosmic-comp: [("DISPLAY", ":0"), ("WAYLAND_DISPLAY", "wayland-1")]
22:08:17.654352 systemd[898]: Reached target Cosmic Session Target.
22:08:17.655166 systemd[898]: Reached target Current graphical user session.
22:08:17.800383 systemd[898]: Started Dynamic output configuration.
22:08:18.944023 systemd[898]: Reached target Startup of XDG autostart applications.
● kanshi.service - Dynamic output configuration
     Active: active (running)
```
On mainline
```
22:08:47.904158 systemd[893]: Reached target Current graphical user session.
22:08:47.905470 systemd[893]: Reached target Fake graphical-session target for non-systemd-aware sessions.
22:08:47.910513 systemd[893]: Dynamic output configuration skipped, unmet condition check ConditionEnvironment=WAYLAND_DISPLAY
22:08:51.277791 cosmic-session[924]: got environmental variables from cosmic-comp: [("WAYLAND_DISPLAY", "wayland-1"), ("DISPLAY", ":0")]
22:08:51.402199 systemd[893]: Reached target Cosmic Session Target.
○ kanshi.service - Dynamic output configuration
     Active: inactive (dead)
  Condition: start condition unmet
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ nix-build nixos --no-out-link -A config.services.displayManager.sessionData.wrapper --arg configuration '{services.desktopManager.cosmic.enable=true;}'
/nix/store/2nwb3pvifm9ldswrcrs7wvngm4vbl218-xsession-wrapper
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
$ grep COSMIC /nix/store/2nwb3pvifm9ldswrcrs7wvngm4vbl218-xsession-wrapper
      KDE|GNOME|Pantheon|Hyprland|niri|COSMIC|X-Cinnamon|X-NIXOS-SYSTEMD-AWARE) echo "1"; exit; ;;
```
```
22:08:17.517692 cosmic-session[924]: got environmental variables from cosmic-comp: [("DISPLAY", ":0"), ("WAYLAND_DISPLAY", "wayland-1")]
22:08:17.654352 systemd[898]: Reached target Cosmic Session Target.
22:08:17.655166 systemd[898]: Reached target Current graphical user session.
22:08:17.800383 systemd[898]: Started Dynamic output configuration.
22:08:18.944023 systemd[898]: Reached target Startup of XDG autostart applications.
● kanshi.service - Dynamic output configuration
     Active: active (running)
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 608590 -p cosmic-session --no-shell --print-result

================================================================================
PR #608590: nixos/display-managers: treat COSMIC as a systemd-aware session
================================================================================
Author: 81reap
Branch: 81reap:cosmic-systemd-aware -> NixOS:master
State: open
Status: Draft

[...]

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/608590
--------- Report for 'x86_64-linux' ---------
1 package built:
cosmic-session

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-608590/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608590 --package cosmic-session`
Commit: `067c17297fa90cf46b6332b0e8f964174a389b7d`

---
### `x86_64-linux`
<details>
  <summary>✅ 1 package built:</summary>
  <ul>
    <li>cosmic-session</li>
  </ul>
</details>


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-608590/nixpkgs
```
  - [x] [Package tests] at `passthru.tests`.
```
[96.11s] machine: (finished: waiting for the VM to power off, in 6.77 seconds)
17:50:52Z [INFO] [L:305] Logging to '/home/alice/cosmic.log'
17:50:52Z [INFO] [L:63] ================================================================================
17:50:52Z [INFO] [L:64] Waiting for COSMIC DE to complete initialization
17:50:52Z [INFO] [L:82] The COSMIC DE is  ready
17:50:52Z [INFO] [L:106] ================================================================================
17:50:52Z [INFO] [L:107] Performing polkit authentication test
17:50:52Z [INFO] [L:119] Running: ['pkexec', '--disable-internal-agent', 'bash', '-c', "echo -n 'polkit test was successful'"]
17:50:54Z [INFO] [L:148] Noticed the pop-up for polkit password authentication
17:51:17Z [INFO] [L:172] ydotool typed the root user's password in the pop-up for polkit authentication
17:51:17Z [INFO] [L:195] polkit stdout: 'polkit test was successful'
17:51:17Z [INFO] [L:196] polkit stderr: ''
17:51:17Z [INFO] [L:199] pkexec command stdout: polkit test was successful
17:51:17Z [INFO] [L:205] The polkit authentication test passed
17:51:17Z [INFO] [L:221] ================================================================================
17:51:17Z [INFO] [L:222] Performing test to launch GUI applications
17:51:17Z [INFO] [L:250] Running: ['cosmic-edit']
17:51:20Z [INFO] [L:287] The GUI application test for 'cosmic-edit' (com.system76.CosmicEdit) passed
17:51:20Z [INFO] [L:250] Running: ['cosmic-files']
17:51:25Z [INFO] [L:287] The GUI application test for 'cosmic-files' (com.system76.CosmicFiles) passed
17:51:25Z [INFO] [L:250] Running: ['cosmic-player']
17:51:28Z [INFO] [L:287] The GUI application test for 'cosmic-player' (com.system76.CosmicPlayer) passed
17:51:28Z [INFO] [L:250] Running: ['cosmic-reader', '/nix/store/h3fabliahnvvcvmcjxai4x95s9rignha-empty-pdf']
17:51:31Z [INFO] [L:287] The GUI application test for 'cosmic-reader' (com.system76.CosmicReader) passed
17:51:31Z [INFO] [L:250] Running: ['cosmic-settings']
17:51:38Z [INFO] [L:287] The GUI application test for 'cosmic-settings' (com.system76.CosmicSettings) passed
17:51:38Z [INFO] [L:250] Running: ['cosmic-store']
17:51:41Z [INFO] [L:287] The GUI application test for 'cosmic-store' (com.system76.CosmicStore) passed
17:51:41Z [INFO] [L:250] Running: ['cosmic-term']
17:51:44Z [INFO] [L:287] The GUI application test for 'cosmic-term' (com.system76.CosmicTerm) passed

[96.11s] cleanup
[96.11s] (finished: cleanup, in 0.00 seconds)
/nix/store/f0lg6v9pm0fs8p6ac9kd8adk6xm1qib4-vm-test-run-cosmic
/nix/store/rfb6i55hfhq419d8nkba2azd642mchis-vm-test-run-cosmic-autologin
/nix/store/yl8dy58xi5p4dfzyv34sgv606yiv7ssd-vm-test-run-cosmic-autologin-noxwayland
/nix/store/g20dhhg9a382vmzvw1wx0f4200hs8asb-vm-test-run-cosmic-noxwayland
```
  - [x] [NixOS tests] in [nixos/tests].
```bash
$ nix-build -A nixosTests.ly --no-out-link
/nix/store/88plzpnckbhs27r3qx17yzxlrmzpi0p8-vm-test-run-ly

$ nix-build -A nixosTests.cosmic --no-out-link
/nix/store/f0lg6v9pm0fs8p6ac9kd8adk6xm1qib4-vm-test-run-cosmic

$ nix-build -A nixosTests.cosmic-autologin --no-out-link
/nix/store/rfb6i55hfhq419d8nkba2azd642mchis-vm-test-run-cosmic-autologin
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608590
base-commit: 4ed08cd7a6a6aebfe9306256b23ed97cf1e8a563
