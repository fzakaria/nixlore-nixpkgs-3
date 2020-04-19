From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] treewide: replace bazaar with breezy
Date: Sun, 19 Apr 2020 09:01:43 +0000
Message-ID: <85539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85539
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix #80740

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change (see below)
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (see below)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### nix-review report

Result of `nixpkgs-review` [1](https://github.com/Mic92/nixpkgs-review)

  9 package built:
- cabal2nix
  - dep2nix
  - flatpak-builder
  - hydra-migration
  - hydra-unstable
  - nix-prefetch-bzr
  - nix-prefetch-scripts
  - nix-update-source
  - vcstool

###### closure size increase

As @jtojnar noticed, breezy constitues a large increase in closure size due to an issue in `python3Packages.secretstorage`. The solution is trivial but I decided to deal with this in another PR not to mix up the two changes in the results of nix-review.

edit: Fixed in #85571

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85539
base-commit: 2892a24695f1f7bb7031b4647914c129071432d9
