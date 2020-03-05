From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] standardnotes: 3.0.15 -> 3.3.3
Date: Thu, 05 Mar 2020 08:53:36 +0000
Message-ID: <81812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81812
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This package use appimage-run that i think is not intended to be used in such derivation! it lands to file in ~/.cache/appimage-run/6366d0a37cbf2cf51008a666e40bada763dd1539173de01e093bcbe4146a6bd8/squashfs-root
. Imho , we should not allow to do that.

I can't test i386 and i don't really care this package btw. but it still better than the current expression.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @tilpner @M-Gregoire

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81812
base-commit: c4f21fdafc448a9ebdbd9a902879bfd89e1977e5
