From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd.network.dhcpNetworks: init nixos option
Date: Sat, 26 Oct 2019 20:02:28 +0000
Message-ID: <72044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72044
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this allows to configures common physical interfaces (en*, wl*) with dhcp

###### Motivation for this change

After [switching to networkd](https://github.com/NixOS/nixpkgs/issues/10001), we should still provide a plug-and-play experience for common physical device and make it easy to configure a non-standard interface with dhcp.

###### Things done

This allows to set `systemd.network.dhcpNetworks` as a list of `systemd.network.networks.matchConfig.Name`s for being configured by DHCP.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
- [x] Tested compilation
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### TODO

This PR is a suggestion, based on my current solution, using networkd on a Desktop and Laptop.

Maybe this should be derived from network.useDHCP instead, but I think it's good to have a central switch for that behavior.

###### Notify maintainers

cc @fpletz @arianvp @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72044
base-commit: 4c0afa17702c32f40c70482bd16e47b37b30214e
