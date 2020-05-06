From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cnijfilter-common: add generic build method for Canon printer drivers (help needed)
Date: Wed, 06 May 2020 11:36:04 +0000
Message-ID: <87083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87083
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Older Canon printers need a different driver version for each printer. Currently we have a couple of versions implemented by hand, but it would be much better to have a generic implementation that can build any version. This package is a port of a Gentoo solution found [here](https://github.com/tokiclover/bar-overlay/tree/master/net-print/cnijfilter).

###### Things done
I've ported the generic framework and mostly got it working. I've also added an instance of a particular driver version. It would be great if someone could help me out with finishing it.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87083
base-commit: 1c2f01d8da8fc3a6d1963e9c8c1297250cd36fd0
