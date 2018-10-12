From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Glob093 doesnt exist
Date: Fri, 12 Oct 2018 15:14:13 +0000
Message-ID: <48275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48275
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
```bash
  ~/nixpkgs $ nix repl default.nix
  ~/nixpkgs $ nix repl default.nix 
   Welcome to Nix version 2.0.4. Type :? for help.

   Loading 'default.nix'...
   Added 9532 variables.

   nix-repl> haskell.packages.ghc861.Glob 
   error: attribute 'Glob_0_9_3' missing, at 
  /home/user/nixpkgs/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix:52:10
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48275
base-commit: 7969b9ed3ce1b1792e7a59845364e2f3c2134bbb
