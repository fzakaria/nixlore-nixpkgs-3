From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cmake: 3.12.1 -> 3.12.2
Date: Mon, 28 Jan 2019 20:17:20 +0000
Message-ID: <54836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54836
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Trying to use cudatoolkit-10 with magma and running into a bug solved by upgrading cmake. Reference: https://github.com/clab/dynet/issues/1457#issuecomment-423931508

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I'm not 100% sure how to test this locally. I tried checking `nix path-info -S` and `nix-shell -p nox --run "nox-review wip"`. nox returns `No uncommit changes. Did you mean to use the "--against" option?` and I'm a bit too new at nix to figure it out. I figure this will impact most packages and it might be easier to let CI do this. I have verified the binary on Ubuntu and NixOS, and have passed the current blocker I am facing with magma+cuda-10.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54836
base-commit: eb6df5f186ecb161f14f6775bc159541bd8380c2
