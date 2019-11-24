From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netplan: init at 0.98+git20191004
Date: Sun, 24 Nov 2019 18:21:34 +0000
Message-ID: <74062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74062
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

During the NixOS network hackathon we looked a bit at netplan and how they structure the configuration of (complex) network setups. This is a very simple attempt to package netplan. It might not work during runtime but it is good enough for experimenting with the generators.

In order for this to be use able we have to fix a bunch of hardcoded paths and/or set more environment variables for the wrapper.

The latest stable release didn't build due to errors in their Makefile.
Going for the at this time current master branch instead. The packages
needs a bunch of cleaning up in order to be portable. Currently that is
done during the postPatch phase but I intend to file upstream PRs to fix
those.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @flokli @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74062
base-commit: a52d7674cc7bdf5fbccf1d273fadc58f008c839e
