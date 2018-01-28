From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [RDY] buildLinux: Add more overrides
Date: Sun, 28 Jan 2018 10:26:40 +0000
Message-ID: <34351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34351
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Make linux kernel packaging easier & nix-shell work smoother, possibly as part of https://github.com/NixOS/nixpkgs/issues/34274#issuecomment-360815413

- adds possibility to override fields that currently belong to the hostSystem part (namely autoModules and preferBuiltin) . Otherwise one has to run this kind of commands https://github.com/NixOS/nixpkgs/pull/29944#issuecomment-360627518. Hopefully this can also allow to Remove "argsOverride" from linux kernel https://github.com/NixOS/nixpkgs/pull/32014 and also address https://github.com/NixOS/nixpkgs/issues/20187
- make it easier to work in a nix-shell, to prevent https://github.com/NixOS/nixpkgs/pull/31463

###### Things done
- Added error message in generate-config.pl
- moved the `$buildRoot` to within the source folder, this way it doesn't have to be created before the unpackPhase and make it easier to work on kernel source without running the unpackPhase.
- defined buildLinux as generic.nix instead of manual-config.nix . This way one can run
```
buildLinux (rec {
  mptcpVersion = "0.93";
  modDirVersion = "4.9.60";
  version = "${modDirVersion}-mptcp_v${mptcpVersion}";
  # autoModules= true;
```
instead of
```
import ./generic.nix (rec {
  mptcpVersion = "0.93";
  modDirVersion = "4.9.60";

```
which looks more userfriendly (more similar to the rest of nixpkgs, e.g.,buildPythonPackage, buildLua). If allows to merge at a later date the generic.nix and manual-config.nix to simplify the derivation (https://github.com/NixOS/nixpkgs/issues/2296).

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

@Ericson2314 If you agree with it, I might replace the `./import generic.nix` by `buildLinux` other than mptcp. I added ncurses as a dependancy because I hate not being able to edit my kernel .config manually when in my shell. I could remove it or make it optional.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34351
base-commit: 9548028a22f3fbc44a450d5ccedaa722479a23ec
