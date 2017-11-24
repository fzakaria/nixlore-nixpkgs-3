From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Load libinput xorg config correctly
Date: Fri, 24 Nov 2017 00:40:55 +0000
Message-ID: <31995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31995
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
evdev is broken in GNOME (https://github.com/NixOS/nixpkgs/issues/31670) so we need to use libinput. GNOME enables libinput but the NixOS module did not load the Xorg configuration resulting in libinput not being used.

I also had switch the base xkb rules to evdev. Not sure what the difference is ([asked here](https://unix.stackexchange.com/questions/406688/what-is-the-difference-between-base-and-evdev-xkb-rules)) but the latter does not seem to produce a mangled keyboard layout.

###### Things done

Tried with GNOME 3.24 and 3.26.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/31995
base-commit: b0bf60a4e28171c7394852a06691cc52754aea7d
