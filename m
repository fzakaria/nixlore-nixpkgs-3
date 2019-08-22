From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] machinectl compliant NixOS installation
Date: Thu, 22 Aug 2019 06:05:40 +0000
Message-ID: <67232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67232
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Patched _nixos-install_ to get a system-nspawn complient NixOS installation.
* Patched NixOS option _boot.isContainer_ to cover the incompatibility of resolvconf and networkd.
* Patched NixOS activation script "var" to deactivate immutability of /var/empty in case of a container

###### Motivation for this change
Simple installation of NixOS into a systemd controlled container via machinectl.
Used networkd to get working network setup without additional configuration.

see also #9884 and #35364

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers
cc @nbarbey
cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67232
base-commit: b31931adf5093f43834ea6911cf953f6f8c75da7
