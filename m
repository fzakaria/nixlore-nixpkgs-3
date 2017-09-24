From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] guile-modules: add vyp as maintainer to unmaintained guile modules
Date: Sun, 24 Sep 2017 11:22:41 +0000
Message-ID: <29732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29732
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When [packaging guile-fibers](https://github.com/NixOS/nixpkgs/pull/29727), I noticed that a lot of the guile modules are unmaintained, so I would be happy to (try to) maintain them.

I also took this opportunity to rename the guile modules attributes in pkgs/top-level/all-packages.nix to be consistent kebab case (vs camel case and snake case), because git grepping showed that the ones I renamed were relatively unreferenced throughout nixpkgs. In fact only g-wrap referenced one of them, and the other references were from other guile modules themselves. Still, this at least affects @taktoa and @amiloradovsky, so you guys would have to be okay with this? Also, maybe there is a policy against renaming top level attributes? Obviously I'm willing to revert this change if anyone has issues with it.

I also took the opportunity to make a lot of stylistic changes to the modules I've added myself as maintainer for, seeing as though I would be the sole maintainer (so I think no one should have issues with it).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29732
base-commit: f069ee7af68ecb6aea4ac9c3cdbd234e714b726e
