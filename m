From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/22] lib: Fix #30902 on 18.03
Date: Sun, 18 Mar 2018 17:55:29 +0000
Message-ID: <37337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37337
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

@vcunat this is a version of https://github.com/NixOS/nixpkgs/pull/34444 and all dependent and fix-up PRs for 18.03. I based that chain off the common ancestor of `release-18.03` and `master` so these are in fact the same commits (!), but we could of course do cherry-picks too per usual.

There is 1 more commit needed to work around a uboot thing. That wasn't needed on `master` because @lopsided98 kindly including the proper solution in https://github.com/NixOS/nixpkgs/pull/36232 on staging, which was then recently merged back to master.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37337
base-commit: 4833d90e96d47cd8f1d80be60a003480137a4cb6
