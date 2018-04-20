From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deriving compat was unneeded and prohibitive
Date: Fri, 20 Apr 2018 18:06:02 +0000
Message-ID: <39269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39269
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
attempting to evaluate ghc841 or ghc842 with 'haskell.packages.ghc841' or 'haskell.packages.ghc842' would error because of attribute 'deriving-compat_0_4_1' missing. This issue has been present since the release of ghc841, but I kept forgetting to fix it.

###### Things done
Removed what is visible in the PR's commit diff - also made sure that 'haskell.packages.ghc842.deriving-compat.version' returned "0.4.1" to ensure that the lines present were unnecessary.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39269
base-commit: b5fd3a0bc70671904d1b99cd6ce55646b151bace
