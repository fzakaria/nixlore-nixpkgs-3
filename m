From: "cruizh" <cruizh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fava: 1.3 -> 1.5, refactor and fetchfromPypi
Date: Fri, 03 Nov 2017 23:06:53 +0000
Message-ID: <31212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31212
X-GitHub-Login: cruizh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The old version was too buggy and didn't seem to work properly. Furthermore, the build file was referring to the wrong homepage and needed a bit of refactoring.

###### Things done
Updated the version and simplified the build, now fetching from Pypi instead of from Github (twice!?).

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31212
base-commit: 4f7c0aed38d0dc3f7f8650d89949b1914b54aef1
