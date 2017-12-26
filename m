From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rootston module: better defaults
Date: Tue, 26 Dec 2017 20:15:18 +0000
Message-ID: <33085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33085
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

cc @primeos
- [x] Don't use X11's urxvt, because it has no decoration and so no movable with mouse.
Use weston-terminal instead of it. If you don't like weston-terminal, swap with termite (another wayland native). I mainly put weston-terminal because orbment and way-cooler use it by default.
Looks like wlroots author even uses gnome-terminal https://github.com/swaywm/wlroots/pull/488#issuecomment-352012758
- [x] Don't use half-working dmenu
rofi works great for me as been suggested at https://github.com/swaywm/sway/issues/1367#issuecomment-334348378
- [x] Use dconf like in sway and way-cooler modules
Useful to testing e.g. scaling in rootston. To ensure that all GTK3 programs will use configured font size and other settings.
- [x] extraSessionCommands is useful e.g. for enabling qtwayland without poking with shell and environment.

BTW The reason why urxvt and dmenu are used in sway module is because default Sway configuration uses them.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33085
base-commit: 4271a210b0ac9fbbea5382ddee1cfa835f3e35b9
