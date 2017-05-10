From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openmpt123: don't build pulseaudio driver, libao: build both pulse and alsa drivers
Date: Wed, 10 May 2017 19:18:39 +0000
Message-ID: <25680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25680
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

First commit:
Don't build pulseaudio driver for openmpt123 because:
1. It then becomes default driver, but driver auto-selection is not provided https://source.openmpt.org/browse/openmpt/trunk/OpenMPT/openmpt123/openmpt123.cpp?op=diff&rev=6427&peg=6427
2. We already use sdl2 driver

Second commit:
libao has driver auto-selection, so for Linux always add alsa driver in addition to pulse in case user doesn't run PulseAudio sound server, and in opposite case pulse driver has higher priority anyway https://xiph.org/ao/doc/drivers.html

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25680
base-commit: 0e93069c7f40c98cc41de32335846fc5a6eb79f6
