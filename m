From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sway module: make it useful to end user
Date: Wed, 25 Oct 2017 17:15:54 +0000
Message-ID: <30800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30800
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Make `programs.sway` module more useful. Now it's fine for starting sway directly from console which is recommended way to start sway https://github.com/swaywm/sway/wiki#login-managers
This way `services.xserver` is not required at all (there is XWayland package if X11 compatibility is needed)
Nevertheless `config.services.xserver.windowManager.sway` efforts (https://github.com/NixOS/nixpkgs/pull/19663, https://github.com/NixOS/nixpkgs/pull/30493#issuecomment-338021853) should not be phased out, since some people would prefer to use login manager as they may need to run some Xorg window manager in addition to sway or their setup relies on complex xsession procedure which display manager does. But for other cases it's far from ideal, since login managers depend on running Xorg.

Change list
- Clean sway and wlc packages a bit (remove unneeded dependencies, enable parallel building, ...)
- Patch wlc 0.0.10 so XWayland is no more required to be installed (https://github.com/NixOS/nixpkgs/pull/30493#issuecomment-337931600, https://github.com/swaywm/sway/issues/1428)
- Run sway via dbus-launch (https://github.com/swaywm/sway/issues/1372#issuecomment-337812854; more generally, sway 0.14+ needs this to have whole bar working)
- Enable hardware.opengl.enable and fonts.enableDefaultFonts, so sway starts and fonts are at place (again we imly services.xserver is disabled)
- Add extraSessionCommands (this one is needed for some sway setup, see https://github.com/swaywm/sway/wiki#keyboard-layout, https://github.com/NixOS/nixpkgs/pull/30800/files#diff-6e5cea7d47d770c0b23ced3eb395a069R28) and extraPackages options similarly to i3 module
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30800
base-commit: a26b6c42908d2328aedf61ade188d1d363b95a24
