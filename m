From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] singular: 3.1.7 -> 4.1.1
Date: Wed, 11 Apr 2018 13:44:41 +0000
Message-ID: <38768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38768
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- update singular
- add factory and gfanlib support (apparently does not increase package size, although gfanlib does add one new (small) dependency)
- add semi-optional dependencies suggested by upstream (ntl, flint)
- copy into `$out/lib` instead of `$out/LIB` (which conflicts with `$out/lib` and results in weird `nix~case~hack` stuff when building remotely)
- add a simple install check that starts singular and tries to load a package
- adds mpfr as a propagated build input for flint (listed as a dependency at http://www.flintlib.org/ and flint.h imports mpfr.h)

Maintainer: @7c6f434c (who apparently is the maintainer for all the software I touch, sorry).

~~I still have to `nox-review` (`nox-review wip` doesn't work for some reason and I want to test on another PC than I developed on anyways, which is why I didn't do it before submitting the PR).~~

###### Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/38768
base-commit: 9a9c38eee891435887466769cf08374325a7bcaa
