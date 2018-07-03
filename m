From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] pythonPackages.cvxopt: fix transient test failure
Date: Tue, 03 Jul 2018 15:19:56 +0000
Message-ID: <42918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42918
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

For some reason after the openblas 3.0.1 update
(c8ed322b04bd1777c5f5ae6d06820983d6859b49), cvxopt fails to build with
the pinned glpk. Removing that dependency override fixes that. Its not
very pretty because now sage depends on 2 different glpk versions. But
it should be enough until the next glpk update, which will make the glpk
pinning unnecessary (https://trac.sagemath.org/ticket/24824).

I have really no clue how a minor version update in openblas made the build (test) of cvxopt fail, but who understands computers anymore anyhow...

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42918
base-commit: fec309aee46c7faa53fd05fcab5e2dcc1bd03f05
