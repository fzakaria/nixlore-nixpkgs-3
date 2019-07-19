From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Fri, 19 Jul 2019 10:12:13 +0000
Message-ID: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work in progress, need some help.

###### Motivation for this change
To fix https://github.com/NixOS/nixpkgs/issues/27323

###### Things done
The binaries are build from source successfully (thanks to @layus and @vcunat for [helping](https://github.com/wizzup/canon-capt/pull/2) me)

###### Things undone
- I don't know how to install `systemd` service file
- I don't know how to install `ppd` files to `cups`
- There are some `cups` [steps](https://wiki.archlinux.org/index.php/Canon_CAPT) to install the printer not included (eg. start the service) that should be done for NixOS's `configuration.nix`

Note: I have merge the whole history from my [repo](https://github.com/wizzup/canon-capt), that's why the change is big. Have no idea to do it the other way to preserve contributions records form @layus

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65069
base-commit: b686a0b55bdf745393069d1eb643c36a79e71957
