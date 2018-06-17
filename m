From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpd: add NixOS tests
Date: Sun, 17 Jun 2018 01:02:47 +0000
Message-ID: <42118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42118
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change adds NixOS tests for the MPD (Music Player Daemon) module.
Tests include:

- Playing audio locally using ALSA directly.
- Playing audio locally using PulseAudio (backed by ALSA).
- Playing audio from an external client.
- Rejecting an external client when it's not explicitly allowed (default configuration).

~These tests revealed a bug in the MDP module: Unlike the playlist directory, the music
directly is not created prior to starting MPD, causing MPD client commands to fail.
This change includes a fix for the aforementioned bug.~

refs #41772

###### Motivation for this change

The intent of this change is to prepare the MDP module to be extended so it can optionally be configured to run as a systemd user service. These tests are meant to confirm the functionality of the MPD module as it stands today and mitigate the risk of making changes in the future.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - ~[ ] macOS~
   - ~[ ] other Linux distributions~
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ~[ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`~
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Note

~There's currently an issue with polkit. Because it doesn't build these tests will not run. However, they do run on nixos-unstable (4b649a99d84). In addition, something funky is going on with this markdown. I didn't intend this paragraph to be in-your-face like this. My troubleshooting muscles are done for today.~

It builds now and the tests run.
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42118
base-commit: 98eefba1906e8333d17f537d2b059362027f6660
