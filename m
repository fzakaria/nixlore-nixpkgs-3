From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Import cross-compilation patch for clock
Date: Sat, 16 Mar 2019 10:36:02 +0000
Message-ID: <57748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57748
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

taken form https://github.com/input-output-hk/iohk-nix/blob/master/patches/clock-0.7.2.patch

###### Motivation for this change

This allows 

    nix-build -A pkgsCross.musl64.haskellPackages.clock

which maybe eventually allows a [static build of cachix](https://github.com/cachix/cachix/issues/184).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57748
base-commit: 0610d30e5b9920787c0b53a271b0cd1fde66aeb2
