From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `sourceRoot` requires specifing the base directory?
Date: Fri, 03 Nov 2017 03:03:03 +0000
Message-ID: <31172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31172
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using `sourceRoot` that isn't `.`, some weird things are happening.

### Steps to reproduce

I have a project split between three subdirs. `web/`, `cli/` and `api-common/`.

In the `web/` I'm trying to build the `web` part from `web/` and `api-common/`.

For this to work I have to change `sourceRoot`.

If I do:
```
[futex:web]$ ls ..
api-common  cli  web
[futex:web]$ cat default.nix 
{ pkgs ? (import <nixpkgs> {})}:

pkgs.rustPlatform.buildRustPackage rec {
  name = "hackeraudit-web-${version}";
  version = "HEAD";

  src = builtins.filterSource (p: t:
      pkgs.lib.cleanSourceFilter p t &&
      baseNameOf p != "target" &&
      baseNameOf p != "rusty-tags.vi" &&
      (
       (builtins.match ".*/web.*" p != null) ||
       (builtins.match ".*/api-common.*" p != null)
      )
  )  ./.. ;

  sourceRoot = "web";

  cargoSha256 = "139q1bkw0fmha3iq7vj5cihdhg1in8j1qhy42p73g8728g6iz5wx";
}
```
This fails with:
```
[futex:web]$ nix-build
(...)
unpacking source archive /nix/store/67468bhm9izavllk4rzh9n1rg36igzlc-hackeraudit
source root is ./web
chmod: cannot access './web': No such file or directory
builder for ‘/nix/store/x5y3nwn60gbip99d7diz41a8japmq0lq-hackeraudit-web-HEAD-vendor.drv’ failed with exit code 1
error: build of ‘/nix/store/x5y3nwn60gbip99d7diz41a8japmq0lq-hackeraudit-web-HEAD-vendor.drv’ failed
```
After analyzing `strace -efile -ff -yy -v -s 128 nix-build`, I've discovered that for whatever reason, what I acutally have to use is:

`sourceRoot = "hackeraudit/web";`

as the CWD of `chmod ./web` when fails is `/tmp/nix-build-hackeraudit-web-HEAD-vendor.drv-0/`, but the directory I intended to `sourceRoot` is actually `/tmp/nix-build-hackeraudit-web-HEAD-vendor.drv-0/hackeraudit/web` , and not `/tmp/nix-build-hackeraudit-web-HEAD-vendor.drv-0/web` as I would expect it.

I don't understand it, because `hackeraudit` is the name of directory that `web/`, `cli/` and `api-common/` are inside, and I did not use it anywhere else, I belive.

I think this issue was already reported once: https://github.com/NixOS/nixpkgs/issues/15495

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
$ lsb_release -a
LSB Version:    :core-4.1-amd64:core-4.1-noarch:cxx-4.1-amd64:cxx-4.1-noarch:desktop-4.1-amd64:desktop-4.1-noarch:languages-4.1-amd64:languages-4.1-noarch:printing-4.1-amd64:printing-4.1-noarch
Distributor ID: Fedora
Description:    Fedora release 26 (Twenty Six)
Release:        26
Codename:       TwentySix
```
* Nix version: (run `nix-env --version`)
```
$ nix-env --version
nix-env (Nix) 1.11.15
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"18.03pre119029.26e4f6f4f8"
```
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
```
$ grep build-use-sandbox /etc/nix/nix.conf
grep: /etc/nix/nix.conf: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31172
