From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] melpa-packages: 2019-10-24
Date: Thu, 24 Oct 2019 16:36:46 +0000
Message-ID: <71922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71922
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update melpa packaes via update script.

Unupdated set fails to build lua-mode:
```
hash mismatch in fixed-output derivation '/nix/store/cphk12y9f03q9a4grly0zgss68a2q9hw-source':
  wanted: sha256:0cawb544qylifkvqads307n0nfqg7lvyphqbpbzr2xvr5iyi4901
  got:    sha256:0i38fkq50g1z1lvvjm1k4qdzjizv8kqm3j3523s9s72vbmal7jy4
cannot build derivation '/nix/store/x193v4qbcw27ns9px6s59pqxkn0rczyy-emacs-lua-mode-20190113.1050.drv': 1 dependencies couldn't be built
```
Works fine after update.

Tested with my emacs package set—works fine.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71922
base-commit: f8d639b0188ddc9f58463f8f62beb67fb0137211
