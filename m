From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/26] [WIP] pkgs: pulseaudio -> pressureaudio; nixos: override when running a daemon
Date: Fri, 23 Feb 2018 04:04:13 +0000
Message-ID: <35374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35374
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

An idea that struck me when writing https://github.com/NixOS/nixpkgs/pull/35292#issuecomment-367564855 (see https://github.com/NixOS/nixpkgs/pull/35355#issuecomment-367864633 for in-depth explanation of the motivation behind every part of that comment).

With this we link against pressureaudio by default to provide `libpulse` API over pure ALSA to apps that refuse to properly work over ALSA themselves (e.g. Firefox).

NixOS then overrides this with `pulseaudioLib` via `LD_LIBRARY_PATH` when user enables the daemon service (`pressureaudio` and `pulseaudioLib` are link-time-compatible).

This way users that don't run PulseAudio daemon and don't want to link against `pulseaudioLib` for religious and/or security reasons don't need to make any overrides, while PulseAudio daemon users stay happy.

This also significantly reduces closure size when not running PulseAudio daemon since `pressureaudio` (`apulse`) is tiny in comparison to `pulseaudioLib` and requires only `alsaLib` and `glib`.

It is a mass rebuild, but none of my PRs to `staging` got merged this month, so.

###### Things not done

- [X] Not tested with `hardware.pulseaudio.enable` set. I refuse to set it for ethical reasons. But the change seems trivial enough that it should work.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of some pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` Seems to work.
- [X] Tested execution of many binary files of the changed packages. Seem to work.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35374
base-commit: 874a50ed17845311732cdc18ed3fa3a99cb2288b
