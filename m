From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Stable/pylint
Date: Sat, 20 Oct 2018 14:33:03 +0000
Message-ID: <48748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48748
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Pylint won't work with python 2.7, so I backport two commits from master, which add
pylint (and astroid) in last versions capable to work with python2.7 (conditionaly, only for py2.7)

Before merge:
```
[avn@bulldozer:pts/5]~/nixos/nixpkgs% nix-build -A pkgs.python27Packages.pylint                                                                                                
error: pylint-2.1.1 not supported for interpreter python2.7
```
After:
```
[avn@bulldozer:pts/5]~/nixos/nixpkgs1% nix-build -A pkgs.python27Packages.pylint                                                                                               
these derivations will be built:
  /nix/store/nw8l1rw57b3n34w60w2rdpa8jgxp9r8v-python2.7-astroid-1.6.5.drv
  /nix/store/04nqnrv7p404mr1gcfn210i11m51cypk-python2.7-pylint-1.9.2.drv
these paths will be fetched (1.67 MiB download, 5.82 MiB unpacked):
...<some output stripped>...
/nix/store/hyl3qjrrvfamlds7hdnh9yfwbza0jsk6-python2.7-pylint-1.9.2
[avn@bulldozer:pts/5]~/nixos/nixpkgs% ./result/bin/pylint --version                                                                                                            
No config file found, using default configuration
pylint 1.9.2, 
astroid 1.6.5
Python 2.7.15 (default, Apr 29 2018, 23:18:59) 
[GCC 7.3.0]
```
Python 2.6 still have latest pylint (building output skipped)
```
[avn@bulldozer:pts/5]~/nixos/nixpkgs%  nix-build -A pkgs.python36Packages.pylint
/nix/store/sq97g8z3g5q2v51nsmp4d5acbkm2yq6g-python3.6-pylint-2.1.1
[avn@bulldozer:pts/5]~/nixos/nixpkgs32% ./result/bin/pylint --version                                                                                                          
pylint 2.1.1
astroid 2.0.4
Python 3.6.6 (default, Jun 27 2018, 05:47:41) 
[GCC 7.3.0]
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
/cc @samueldr

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48748
base-commit: 35421cfdf7b9dc142e7b65dd6b3a32970b1b33e8
