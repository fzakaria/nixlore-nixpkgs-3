From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix stdenv-native and fix rebasing on cygwin
Date: Sat, 14 Apr 2018 12:11:55 +0000
Message-ID: <38932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38932
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As described in issue #38825, `stdenv-native` is broken on master and `release-18.03` because the mandatory `bintools` parameter is not propagated. This pull requests fixes this.

Furthermore, on Cygwin rebasing is also broken. When I try to build any package on Cygwin, it will show:

```
rebase: Invalid Baseaddress 0x200000000, must be > 0x200000000
```

It appears that increasing the base offset by 1 seems to do the trick.

In addition to merging this to master, you probably want to cherry pick and apply this to `release-18.03` as well -- it has exactly the same problem.

###### Things done

Compose a bintools package, change the base offset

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
GitHub: https://github.com/NixOS/nixpkgs/pull/38932
base-commit: 72b27f2519ff8fcd5c7b45c00580049c618a1eb5
