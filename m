From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackage.datatable: 0.8.0 -> 0.9.0
Date: Fri, 13 Sep 2019 23:35:51 +0000
Message-ID: <68716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68716
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
#68361

bumped version while fixing build
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @
```
[3 built (1 failed), 43 copied (736.8 MiB), 101.5 MiB DL]
error: build of '/nix/store/x1594jhpklc5ch3snxqgh6sbr3l9pbw7-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/68716
1 package failed to build:
python37Packages.optuna

3 package were build:
python37Packages.dask-xgboost python37Packages.datatable python37Packages.xgboost
```
optuna is broken by lightgbm which is addressed here: #68719

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68716
base-commit: beb59b76cfc71cc17f35be243f7ff556a30021d6
