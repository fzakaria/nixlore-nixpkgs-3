From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bison2: Fix Darwin runtime crash
Date: Thu, 28 Jun 2018 09:59:12 +0000
Message-ID: <42722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42722
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Noticed bison2 crashes on startup on Darwin. Don't know if bison2 is significant any more.

Before:
```
$ nix-shell -I nixpkgs=channel:nixpkgs-unstable -p bison2 --run 'bison --version | head -1'
.../nix-shell-21482-0/rc: line 1: 22036 Abort trap: 6           bison --version
```
After:
```
$ nix-shell -I nixpkgs=. -p bison2 --run 'bison --version | head -1'
bison (GNU Bison) 2.7
```
Similar change to the same underlying code that caused a similar problem with cvs: https://github.com/NixOS/nixpkgs/commit/e49f601b7f84e2bfe1b5c1487e132fcbb4284f91

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42722
base-commit: f7781f52933ff4a83d1396f6255dfa91e727dc7c
