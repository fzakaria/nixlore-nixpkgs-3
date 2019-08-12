From: "hkjn" <hkjn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add `python3Packages.ckcc-protocol` package, and list it as a dependency for `electrum`.
Date: Mon, 12 Aug 2019 08:38:48 +0000
Message-ID: <66516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66516
X-GitHub-Login: hkjn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The https://coldcardwallet.com/ is a hardware wallet for Bitcoin. This change adds the `python3Packages.ckcc-protocol` package, and lists it as a dependency for `electrum`.

Similar to `keepkey`, `trezor` and `btchip`, `ckcc-protocol` is a plugin,
allowing electrum to communicate with the https://coldcardwallet.com/.

Also ~add `hkjn` to maintainers, and~ list `hkjn` as initial maintainer for `ckcc-protocol`. (Would be happy to hand over to official Coldcard maintainers at any point, if they are willing.)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

N/A

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66516
base-commit: cc21777500d3ae396568bb1bfa3292df1a17edde
