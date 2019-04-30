From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.beam-*: remove obsolete patches
Date: Tue, 30 Apr 2019 11:32:01 +0000
Message-ID: <60477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60477
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was pinged in #59409 because beam stuff had stopped building. Looks like a new version came out after I stopped caring about beam.

This will need a `hackage-packages.nix` update after merge. Not sure if I did the hackage2nix config changes correctly. I believe I have based this change on the correct branch, but will happily rebase if required.

Ping @peti 

###### Things done

I have built the updated version of beam against default GHC and GHC 8.4.4, using the following commands:

```
nix build '((import ./. { config.allowBroken = true; }).haskellPackages.ghcWithPackages(p: with p; [beam-core beam-migrate beam-mysql beam-postgres beam-sqlite]))'
nix build '((import ./. { config.allowBroken = true; }).haskell.packages.ghc844.ghcWithPackages(p: with p; [beam-core beam-migrate beam-mysql beam-postgres beam-sqlite]))'
```

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60477
base-commit: f95a6c4f3c17b06a480b14e0389b5235b9bdac77
