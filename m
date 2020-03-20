From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] improve robustness of various Rust packages
Date: Fri, 20 Mar 2020 07:22:54 +0000
Message-ID: <82982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82982
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some cleanup in preparation for https://github.com/NixOS/nixpkgs/pull/82342.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

@Ma27 I cherry-picked your `librustzcash` fix and reworded the commit message to slightly decouple it from https://github.com/NixOS/nixpkgs/pull/82342.

I built and ran all of these packages by running `{binary} --help`. They all displayed their help flags at least (except for `cfdyndns`, which panicked without some env vars set).

@bhipple A few of the packages that showed up in `git grep target/release` actually need it (or, at least, don't benefit from it being changed to `$releaseDir`). Just figured I'd let you know why I left out `ycmd` and `vdirsyncer`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82982
base-commit: 4f648dfda8eaf2b7c2b3a07bdf1be04d23d62160
