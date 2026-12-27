From: "o-abreu" <o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wfrc: init at 0.1.5
Date: Sun, 27 Dec 2026 19:49:40 +0000
Message-ID: <608192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608192
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227194940.1SluIywB1ar1XyqOmo70rLxPYrlwhwBVsXQBdPcm1H0@z>

Adds [wfrc](https://github.com/Vescrity/wfrc), a small bash script that wraps wf-recorder and wl-screenrec to make screen recording on Wayland compositors easy: area selection via slurp, audio capture via PulseAudio, notifications, automatic clipboard copy, and toggle behaviour (re-invoking it stops the recording and copies the video).

Both backends are wrapped into `PATH`, so `WFRC_RECORDER=wl-screenrec` works out of the box; output location and audio device are configurable via environment variables (`WFRC_FOLDER`, `WFRC_AUDIO_DEV`, ...). It targets niri, Hyprland and other wlroots-based Wayland compositors.

The package is a simple `stdenvNoCC` derivation: it installs the single script and wraps it with the runtime tools (coreutils, libnotify, pulseaudio's pactl, slurp, and both recorders).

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
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608192
base-commit: f467a80961b37ae492274e091950f95222627b86
