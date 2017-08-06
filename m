From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xmonad-with-packages broken by enableSeparateDocOutput
Date: Sun, 06 Aug 2017 15:26:01 +0000
Message-ID: <27982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27982
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[Separating the `doc` output in Haskell packages](https://github.com/NixOS/nixpkgs/blob/740d76371e6c1c76bae4801fc5b736a796c1ebbe/pkgs/development/haskell-modules/generic-builder.nix#L57) has broken xmonad-with-packages. [wrapper.nix](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/applications/window-managers/xmonad/wrapper.nix) is looking for the man pages of all the installed packages in the `out` output of `ghcWithPackages` but `ghcWithPackages` does not have a `share/man` subdirectory.

### Steps to reproduce

Install `xmonad-with-packages` and observe that `$out/share/man` is a dangling symlink into `ghcWithPackages`:
```
$ readlink share/man
/nix/store/2mhnagikzaild0i9fr6zyf2q1qqcjh49-ghc-8.0.2-with-packages/share/man
$ ls -L share/man
ls: cannot access 'share/man': No such file or directory
```

You might need to install it in a separate profile to avoid an error like:
```
collision between directory ‘/nix/store/c09d8sch4kxnh1sim7p5mzf3nq65xkg9-emacs-with-packages-25.2/share/man’ and non-directory ‘/nix/store/0a3ap1j8rlj4ipkcbfngxqywa7834wd0-xmonad-with-packages/share/man’ at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 57.
```

### Potential fixes

1. [The generic haskell builder](https://github.com/NixOS/nixpkgs/blob/740d76371e6c1c76bae4801fc5b736a796c1ebbe/pkgs/development/haskell-modules/generic-builder.nix) could set `outputMan` to `bin`. This would ensure that man pages are always installed alongside their binaries. 

1. `wrapper.nix` could disable the separate `doc` output for xmonad. This would ensure the man page for xmonad gets installed, but not man pages for other packages. See https://github.com/NixOS/cabal2nix/pull/290 for discussions on making sure that disabling the `doc` output does not break the postInstall script.

## Technical details

* System: Up-to-date Arch
* Nix version: 1.11.10
* Nixpkgs version: master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27982
