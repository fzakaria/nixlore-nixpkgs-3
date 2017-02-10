From: "shajra" <shajra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Haskell infrastructure: fix #9871 (overrideCabal)
Date: Fri, 10 Feb 2017 05:22:59 +0000
Message-ID: <22613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22613
X-GitHub-Login: shajra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per the recommendation by @Mathnerd314, this change seems to work with the testing I did.

It makes sense to me why it works, but I think it's in an important enough place that someone with much deeper knowledge of Haskell infrastructure in Nixpkgs should give it a really heavy review.  I only built a handful of packages.  I certainly didn't build all of haskellPackages to vet this change.

I think I followed all the contributor's guidelines.  If I didn't, I'm happy to rebase changes or supply more information.

I also consolidated all the overrideCabal definitions (there were two) into a single definition in haskell-modules/lib.nix.

###### Motivation for this change

This is documented in the associated issue.  overrideCabal has not allowed "un"-overriding of attributes that have been overidden.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22613
base-commit: 03cab2d923afec294e068a30c8bdb4a851415880
