From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Haskell: fix static libs on darwin
Date: Wed, 21 Mar 2018 00:31:16 +0000
Message-ID: <37509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37509
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As far as I can tell, the Sierra links hack goes down a bad code path if we have enableSharedLibraries = false.

Haskell packages broke for me a number of revs ago and I bisected it to https://github.com/nixos/nixpkgs/commit/aa0545130ba15d02d6017277a5561d4f011d0444, but that commit appears to have just made the problem more obvious, since by default it would otherwise be avoided.

Note that this is only a mass rebuild because it changes the expressions for the GHC bootstrapping packages.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37509
base-commit: 1c810f5f834e5356be5dea9ae032348dc56fe196
