From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xfce4-13: init
Date: Sun, 17 Dec 2017 15:26:07 +0000
Message-ID: <32763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32763
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Prepare for upcoming Xfce 4.14 release. Most, but not all, components have been switched to GTK+ 3.

This is a clean-room packaging effort and differs from currently packaged Xfce in some ways:

* build entirely from source, using `xfce4-dev-tools`, source from Git
* package latest versions rather than Xfce 4.12 branch
* mark optional dependencies as such
* abstract away common parts via `mkXfceDerivation`
* attribute names match upstream names
* overridable scope (created via `makeScope`)

There are quite a few Autoconf fixes that had to be made, mostly related to their dbus_glib -> gdbus switch. I've talked with Xfce devs and plan to upstream these fixes before the release.

Everything works, except:

* `xfce4-volumed` is missing (but not `xfce4-volumed-pulse`): release is not tagged
* Doesn't include `xfce4-panel` plugins, yet
* Thunar doesn't seem to work, yet (needs to be wrapped)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/32763
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
