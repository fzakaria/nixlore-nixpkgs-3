From: "asppsa" <asppsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add Octave HG version, use with purePackages.octave
Date: Sat, 01 Apr 2017 01:44:47 +0000
Message-ID: <24520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24520
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Octave's embedding API has some issues in the current version (4.2.x) which causes `purePackages.octave` to segfault. Presumably this is an issue for other packages that use the embedding API also, although I am not really across this.    The issue is fixed in Octave's Mercurial repo, so I have worked on adding an HG version of Octave to nixpkgs.

This set of patches does the following:

- Adds a derivation for building Octave from Mercurial, and adds a listing for this to `all-packages.nix`.  This also required adding the `epstool` package.
- Changes `purePackages.octave` to use the mercurial version of Octave
- Changes the platforms to `none` for both the above packages so that they don't get built by Hydra.  I wasn't sure about this, so if you think it should be built on Hydra, I can change it.


###### Things done

I tried to test using sandboxing, but ran into a lot of errors with shebangs in packages that are needed to build (automake, etc.).  Not sure if it was something I was doing wrong, or if these packages are at fault.  Otherwise I did the bulk of my testing using `nix-shell --pure` on Archlinux.

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24520
base-commit: 4e307b644a75b7f884e79a1f21d8c5ad177b6cdd
