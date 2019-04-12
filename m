From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] pantheon updates, etc.
Date: Fri, 12 Apr 2019 01:18:55 +0000
Message-ID: <59339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59339
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The usual.

###### Summary of changes

* https://github.com/elementary/photos/releases/tag/2.6.3

The gexiv2 0.12 patch is included in this release.

* https://github.com/elementary/switchboard-plug-mouse-touchpad/releases/tag/2.2.0
> Use org.gnome.settings-daemon.plugins.xsettings for middle click paste

That has been hardcoded with a patch.

* Using placeholder in https://github.com/NixOS/nixpkgs/commit/b335d5640c04e7940ba1c00965933b9ad3767519 https://github.com/NixOS/nixpkgs/commit/4a690093b1def766576ae2c577a55c037f5c8d13.

Lastly there's a hardcode-gsettings patch for `networkmanagerapplet` `org.gnome.nm-applet.eap`
that is needed for `wingpanel-indicator-network` and `switchboard-plug-network`.
##### Though mind the commit msg :smile:

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59339
base-commit: 02b59817e7218c60772c13a9aac674fe74146962
