From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell.compiler.ghcHEAD: 20190115 -> 20190601
Date: Tue, 11 Jun 2019 22:42:19 +0000
Message-ID: <63001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63001
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I want a recent version for trying out https://gitlab.haskell.org/ghc/ghc/merge_requests/668

I'm not entirely sure on the version naming, I chose 8.9 because 8.8 is branched off already, and HEAD will once become 8.10

I included the patch not propagated in https://github.com/NixOS/nixpkgs/commit/e001b99710cebbbe5f64d2dbac5dbf8f417962a2, because I still ran into https://github.com/haskell/haddock/issues/900 when compiling the polysemy-zoo package, see https://github.com/commercialhaskell/stackage/pull/4562#issuecomment-493898672. Not entirely sure why that patch doesn't appear to be in HEAD.

Since recent times, current ghcHEAD failed in nixpkgs, see https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.haskell.compiler.ghcHEAD.x86_64-linux, but this updated versions builds just fine.

Ping @peti @ryantm @deepfire @Ericson2314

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
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63001
base-commit: da6a07817ec4ebf47fbeeb2761f709965becb04f
