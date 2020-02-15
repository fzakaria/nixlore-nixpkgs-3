From: "brcha" <brcha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add Xerox Phaser P3250 cups driver
Date: Sat, 15 Feb 2020 20:40:30 +0000
Message-ID: <80202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80202
X-GitHub-Login: brcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added CUPS driver for Xeros Phaser P3250 printer.

###### Motivation for this change

I have a Xerox Phaser P3250dn printer and, while it can work to an extent using a generic postscript driver, advanced options (such as duplex printing) are available only with the proprietary Xerox's driver. Their driver is based on Samsung's driver, but the available samsung-unified-linux-driver doesn't support my particular printer. So I've wrapped their driver into a nix package. I've installed it on my system and the printer works as it should.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80202
base-commit: 25eaaf8e8ad1d2091003c1573dc004ff0fd2a2c6
