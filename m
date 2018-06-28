From: "patternspandemic" <patternspandemic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Thu, 28 Jun 2018 23:47:57 +0000
Message-ID: <42748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748
X-GitHub-Login: patternspandemic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The nixos/neo4j service module was around a year out of date, and incompatible with recent releases of the neo4j package. This change updates the module into working order and adds a number of other useful options to the module.

Some points:
- Testing of most options was performed manually.
- ~~Testing the building of doc strings still needs to occur, as xsltproc kept segfaulting during my attempts.~~
[Performed]
- ~~Options of the previous module version are not really compatible with how the server configs now, thus decided to remove existing renamed option, and not add any more.~~
[Additions made to rename.nix]
- ~~Not sure if adding 8 `mkRemovedOptionModule` for the older options makes sense.~~
[Additions made to rename.nix]
- ~~Maybe backport to 18.03 along with the neo4j package.~~ [Informed this doesn't occur]

Cheers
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42748
base-commit: 9bbb84f622e8c421419e6ca9949a5b55e25c4be8
