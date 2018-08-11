From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nix-repl: Remove"
Date: Sat, 11 Aug 2018 14:53:49 +0000
Message-ID: <44903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44903
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 490ca6aa8ae89d0639e1e148774c3cd426fc699a.

The minimum required Nix version for nixpkgs is still only 1.11, which
means we can't expect people to have `nix repl` available. Removing
nix-repl therefore removes potentially the only nix-repl available to
some people.

We should at least wait until the minimum version is bumped to 2.0, which might only happen in 19.03, see https://github.com/NixOS/nixpkgs/pull/37693. And then it should be a warning in the form of
```nix
{
  # ...
  nix-repl = throw "nix-repl has been retired for nix repl";
  # ...
}
```
Ping @edolstra

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44903
base-commit: b26fcaa5c0debe40b4af5100391d8c09dcd25d6c
