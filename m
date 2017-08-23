From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] eigen: fix configuration file for pkg-config
Date: Wed, 23 Aug 2017 14:54:43 +0000
Message-ID: <28508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28508
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix pkg-config file for eigen3_3 (same as eigen) -> the command:
```
$ nix-shell -p eigen3_3 pkgconfig --pure --run "pkg-config --cflags eigen3"
```
returns something like:
```
-I/nix/store/2f366hh65bb46jpzk5m9wvmbfm8d7fia-eigen-3.3.3//nix/store/2f366hh65bb46jpzk5m9wvmbfm8d7fia-eigen-3.3.3/include/eigen3
```
but it should return  something like:
```
-I/nix/store/8c33w272zvxwaacyharsrmzp2m7827f1-eigen-3.3.3/include/eigen3
```
###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28508
base-commit: 9f2ef9c25b6b80cb70e2ce7cb3c78b4d1dec3b6b
