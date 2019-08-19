From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/xfce4-14: init
Date: Mon, 19 Aug 2019 01:12:04 +0000
Message-ID: <66859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66859
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Based off and completes #37594.

Ideally we would have one xfce module and package set, but things aren't as simple as that.
We have https://github.com/NixOS/nixpkgs/commit/7af5c817cb1b9f4bfc43d8224887a9cfab32a3cb to prevent both of the modules from being used simultaneously, as I'm assuming this could be dangerous.

The following is a quick summary of the changes between #37594
* enable required DBus services
* LibInput is enabled
* add a polkit authentication agent
* only use `xfce4-pulseaudio-plugin` for pulseaudio support in panel (the other one was extra)
* use proper package set for network manager packages
* use `services.xserver.displayManager.sessionCommands` over `extraSessionCommands`
* configuration for Systemd user services

Lastly we dropped [xfce4-mixer](https://github.com/NixOS/nixpkgs/commit/d56805031df301d2175d029a119fd0b7a0e4e82d) because it's abandoned.

###### Further work/Questions

I haven't resynced the thunar plugins patch, not sure if there's compatible plugins at this version?
And should networkmanager be default enabled?

###### Things done

Checked in a VM that with this configuration, we could get past the login and at least show the desktop. No glaring issues are apparent to me.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66859
base-commit: 8b56d205b2e1fa88f21b6b0aa0c709a5b7d4e8ce
