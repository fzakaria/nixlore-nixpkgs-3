From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.openwrt-luci-rpc: init at 1.1.2
Date: Sat, 21 Mar 2020 09:35:37 +0000
Message-ID: <83063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83063
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently home-assistant does not install extra components for [openwrt luci][hass-luci-component] because [openwrt-luci-rpc][openwrt-luci-rpc] hasn't yet been packaged yet. This means that it is missing from the output when [parse-requirements.py][parse-requirements] runs.

Question: should I be running `parse-requirements.py` or is it run automatically at some point?

[hass-luci-component]: https://github.com/NixOS/nixpkgs/blob/473366f5cabfbbc5ed1be4477c90ffe5b30e772c/pkgs/servers/home-assistant/component-packages.nix#L430
[parse-requirements]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/home-assistant/parse-requirements.py
[openwrt-luci-rpc]: https://github.com/fbradyirl/openwrt-luci-rpc

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83063
base-commit: 473366f5cabfbbc5ed1be4477c90ffe5b30e772c
