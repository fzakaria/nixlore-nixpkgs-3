From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rstudio fail to start (correctly)
Date: Thu, 05 Oct 2017 08:52:38 +0000
Message-ID: <30118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30118
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi, I try to use Rstudio from nix.
The installation does not crash. Howerver, rstudio cannot be launch correctly.
```
[nix-shell:~/Projects/environments/nix]$ rstudio
libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
"TypeError: undefined is not an object (evaluating 'window.desktopHooks.notifyRCrashed')"
```
### Steps to reproduce

I used nix-shell with the following default:
```nix
{
  pkgs ? import <nixpkgs> {},
}:
let
  callPackage = pkgs.lib.callPackageWith (pkgs // pkgs.xlibs // self);
  self = rec {
   jupyter_env=pkgs.stdenv.mkDerivation {
        name = "expe";
        propagatedBuildInputs =
        [
          pkgs.python36
          pkgs.python36Packages.jupyter
          pkgs.python36Packages.pyqt5
          pkgs.python36Packages.pandas
          pkgs.python36Packages.docopt
          pkgs.python36Packages.matplotlib
          pkgs.python36Packages.pip
          pkgs.rstudio # Rstudio is here
        ];
      };
  };

in
  self
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
[adfaure@adchire ~]$ lsb_release -a
LSB Version:	1.4
Distributor ID:	Arch
Description:	Arch Linux
Release:	rolling
Codename:	n/a
```
* Nix version: (run `nix-env --version`)
```
[adfaure@adchire ~]$ nix-env --version
nix-env (Nix) 1.11.13
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion)
```
[adfaure@adchire ~]$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.09.1502.19879836d1"
```
However I had the same issue with unstable.

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
```
[adfaure@adchire ~]$ grep build-use-sandbox /etc/nix/nix.conf
grep: /etc/nix/nix.conf: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30118
