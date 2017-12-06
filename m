From: "maiksensi" <maiksensi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Move pluggy to separate module
Date: Wed, 06 Dec 2017 20:24:14 +0000
Message-ID: <32392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32392
X-GitHub-Login: maiksensi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This commit moves pluggy (which was long forgotten) to a separate
module. Pytest introduces pluggy as a dependency. To be able to
react easier to that and to keep it updated more frequently via
`update-python-libraries.sh` it is moved to a separate module.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`) (ran an interactive python with the newly built pluggy)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32392
base-commit: 9ab584833534cfb94e148b2c88ba932ead00bcdb
