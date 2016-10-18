From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] Add fastjet, hepmc, yoda, rivet, lhapdf, herwig, pythia, sacrifice, nlojet++
Date: Tue, 18 Oct 2016 22:58:29 +0000
Message-ID: <19666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19666
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This provides packages for several high energy physics packages, including most known Pythia and Herwig codes. The additions are presented together because of dependencies between packages.

The derivations are mostly done in a standard way, with two exceptions. Rivet uses texlive to render it's plots which brings some minor complications with paths. Also rivet-buildanalysis utility is supposed to invoke the same compiler that rivet was compiled with, so there is a dirty hack to call the cc-wrapper in runtime. The other package, lhapdf, is designed to install it's data files into $prefix/usr/share, which is not a nix way approach. A nix expression to install these data files to a separate store paths is provided. `preferLocalBuild = true` prevents the data files from being cached with Hydra.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19666
base-commit: 7b4a9cd5f3aeabe3abcc7b71fa550ca0754880f8
