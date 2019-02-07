From: "iimog" <iimog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error installing rPackages.phytools
Date: Thu, 07 Feb 2019 22:01:05 +0000
Message-ID: <55418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55418
X-GitHub-Login: iimog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installation of `rPackages.phytools` fails using the current `nixos-unstable` channel or the `master` branch of `NixOS/nixpkgs` (18.09-beta-16955-g70765af1a69).

### Steps to reproduce
```bash
nix-build -E 'with import <nixpkgs> {}; rWrapper.override { packages = [rPackages.phytools]; }';
```
The relevant part of the error message is:
```R
installing
* installing *source* package 'phytools' ...
** package 'phytools' successfully unpacked and MD5 sums checked
** R
** data
** inst
** byte-compile and prepare package for lazy loading
Error : .onLoad failed in loadNamespace() for 'animation', details:
  call: system(paste(which, shQuote(names[i])), intern = TRUE, ignore.stderr = TRUE)
  error: error in running command
ERROR: lazy loading failed for package 'phytools'
```
This error can be fixed by adding to `pkgs/development/r-modules/default.nix`:
```
phytools = [ pkgs.which ];
```
I can create a pull request for that. But I think there is something interesting going on here:
From my quick inspection of the source code it looks like `phytools` itself does not need `which`.
But as part of the installation it tries to load `animation` (which it also installs as a dependency).
And `animation` does need `which` but `animation = [ pkgs.which ];` is already in `pkgs/development/r-modules/default.nix`.
So I wonder why `which` is not available for `animation` when it is loaded through `phytools`?
Understanding this problem might help to come up with a more clever way to fix it than adding `which` as a buildInput for `phytools` (and possibly other packages that depend on `animation`).

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.91, NixOS, 18.09.1834.9d608a6f592 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1834.9d608a6f592"`
 - channels(user): `"nixpkgs-19.03pre168320.2d6f84c1090"`
 - nixpkgs: `/tank/home/user/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55418
