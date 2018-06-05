From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] [WIP] julia 0.7
Date: Tue, 05 Jun 2018 21:27:11 +0000
Message-ID: <41499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41499
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Julia 0.7 is going to be relased soon (R). Since it will bring Pkg3, it will be easier to be able to integrate the package management in nixos. With this attempt I hope to bring julia 0.7-alpha to a good PR state so that upgrading to the released version will be easy. So please tell me how to fix the PR to a decent state, then I'll squash things waiting for the day 0.7 will be officially released

###### Things done
I upgraded the used llvm to 6.0 ([suggested](https://github.com/JuliaLang/julia/blob/master/deps/llvm-ver.make) version). I'm applying llvm patches as [here](https://github.com/JuliaLang/julia/blob/master/deps/llvm.mk), execept one that is needed for mingw32, and 2 that are breaking llvm unit tests. If anybody knows why is welcome.
In julia tests are working, except for 2 that requires network connection (_but_ network presence is checked with getipaddr() that seems to work during tests, even if there's no network). The only other failing test is Distributed but I have to figure out why (it depends on Socket maybe is related to the network).

In this PR i'd also like to drop old julia versions (except for 0.6.2, that must be upgraded to 0.6.3).

I think that patches should be fetched with fetchPatch, but I want a feedback before start messing (compiling it takes like forever so I prefer to do changes only when I'm sure to do the right thing)

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41499
base-commit: e858b285c8a795814970b56f797a3729886b7385
