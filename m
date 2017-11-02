From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] networkmanager: add power saving and mac address randomization options for wifi devices
Date: Thu, 02 Nov 2017 22:26:32 +0000
Message-ID: <31161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31161
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
For some devices, power saving or MAC address randomization should be disabled to improve wifi stability.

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
Relevant documentation for [power saving](https://developer.gnome.org/NetworkManager/stable/settings-802-11-wireless.html).
It was not clear from the documentation whether power saving is enabled or disabled by default.
A nullable option that defaults to not writing the `wifi.powersave` property to `NetworkManager.conf` has been provided.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31161
base-commit: a41342ba584db4765807492ee4c8bb2c8aa2dcd0
