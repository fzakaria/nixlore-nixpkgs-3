From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Rust 1.20.0
Date: Wed, 04 Oct 2017 16:56:54 +0000
Message-ID: <30088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30088
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updating the rust package and cleaning things up a bit. In general nixpkgs doesn't hold unstable software unless there is a specific need so I suggest to remove beta and nightly and rely on nixpkgs-mozilla for those.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

## Newly-broken packages

A number of packages were broken by the update (or just exposed as already broken):

* [ ] pkgs/applications/misc/alacritty/default.nix (no release, git dependencies)
* [ ] pkgs/applications/networking/cluster/habitat/default.nix (git dependencies)
```
error: failed to sync

Caused by:
  found duplicate version of package `urlencoded v0.5.0` vendored from two sources:

        source 1: https://github.com/iron/urlencoded#8157212e
        source 2: registry https://github.com/rust-lang/crates.io-index
```
* [ ] pkgs/applications/window-managers/way-cooler/default.nix (compiler error, new upstream release)
* [ ] pkgs/applications/window-managers/wtftw/default.nix (no release, unmaintianed)
```
error: the lock file needs to be updated but --locked was passed to prevent this
```
* [ ] pkgs/development/tools/misc/tokei/default.nix (cc @gebner )
```
error: the lock file needs to be updated but --locked was passed to prevent this
```
* [ ] pkgs/development/tools/rust/rainicorn/default.nix (no maintainer, unstable)
```
warning: path `src/main.rs` was erroneously implicitly accepted for binary parse_describe,
```
* [ ] pkgs/tools/package-management/cargo-edit/default.nix (new upstream release)
* [ ] pkgs/tools/text/staccato/default.nix (new upstream release)
* [ ] pkgs/applications/altcoins/ethrun.nix (new upstream release)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30088
base-commit: 97d02a78f049dc3287089b11b00d560f3253a554
