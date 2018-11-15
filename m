From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos: switch the package installation prefix from `nixos.` to `nixpkgs.`
Date: Thu, 15 Nov 2018 20:19:10 +0000
Message-ID: <50427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50427
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a proposal to change NixOS so that packages can also be installed with the same prefix as non-NixOS machines:

Before:

    $ nix-env -iA nixos.hello

After:

    $ nix-env -iA nixpkgs.hello

The goal is to reduce the complexity in installation instructions so we can tell all our users to use the same command to install packages. It also fixes issues where `nix search` will return one prefix and then `nix-env` will need the other-one. Or the user having to remember on which machine they are installing a package.

This change is backward-compatible. The main downside is that `nix-env -qaP` takes twice as long to execute.

EDIT: updated the proposal, it was initially about switching channels

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50427
base-commit: 864e943ece15134051f3b8cbe2efdec2f6c11fef
