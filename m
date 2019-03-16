From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] grafx2: 2.4 -> 2.6
Date: Sat, 16 Mar 2019 03:53:18 +0000
Message-ID: <57739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57739
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upgrading Grafx2 to an actively maintained release, as well as ensuring at least one distribution actually attempts truer source builds of dependencies like recoil.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after): adds 421.7kb
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Upgrades Grafx2 from 2.4 to 2.6, introduces its dependency RECOIL at 4.3.1, and introduces RECOIL's dependency `cito` at the latest release 0.4 and the latest Git revision `8cd935e`.

As I was implementing `grafx2`'s `postFetch` hook to insert a revision version file normally included from tarballs, I noticed that `fetchFromGitHub` is inconsistent in how `postFetch` works due to using either `fetchzip` (uses `postFetch`, so user extends on `extraPostFetch`) or `fetchgit` (extends on `postFetch`). The first commit standardizes `postFetch` over forge fetchers and updates all usages in Nixpkgs as needed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57739
base-commit: 4bdd577aff74a50e01c9e20c34defd5d41fda7d2
