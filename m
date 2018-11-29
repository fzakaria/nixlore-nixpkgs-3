From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pkgconfig not configured inside FHS shell
Date: Thu, 29 Nov 2018 05:00:51 +0000
Message-ID: <51211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51211
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With the given pkgconfig, in a nix-shell, only the python libs are
installed properly (with pkg-config).

### Steps to reproduce

With the following config:
```
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSUserEnv {
  name = "buildroot-fhs";
  targetPkgs = pkgs: (with pkgs;
    [
      gnumake
      which
      file
      gcc
      rsync
      flex
      bison
      ncurses
      binutils
      unzip
      cpio
      perlPackages.perl
      perlPackages.XMLParser
      patch
      wget
      python2
      bzip2
      lzma
      bc
      pkgconfig
    ]);
  runScript = "bash";
}).env
```
running nix-shell , then typing echo "$PKG_CONFIG_PATH" you expect to see the pkgconfig
for all the installed libs, instead you only see ```/usr/lib/pkgconfig``` and the contents of this directory are only ```python-2.7.pc  python2.pc  python.pc``` , I would expect bzip2 and lzma present for example.

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.137, NixOS, 18.09pre-git (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.03, unstable"`
 - channels(ac): `""`
 - nixpkgs: `/nix/store/8926k8sf805f9qizl55cbqaj0s70ppms-nixpkgs`
```
Running my own snapshot of nixos 18.09 .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51211
