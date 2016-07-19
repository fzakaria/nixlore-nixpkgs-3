From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The R wrapper script generated fails to propagate environment variables.
Date: Tue, 19 Jul 2016 17:53:37 +0000
Message-ID: <17113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17113
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In R, it is important to have access to one's environment variables, especially the value of `R_LIBS`. However, using the wrapped R script, this and other variables are lost.
### Steps to reproduce

Using the R installed with Nix
```
$ export R_LIBS=$HOME/.Rlibs
$ R -q
> Sys.getenv(c("R_LIBS"))
[1] ""
```
Using R installed externally
```
$ export R_LIBS=$HOME/.Rlibs
$ R -q
> Sys.getenv(c("R_LIBS"))
[1] "/home/rahul/.Rlibs"
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
| lsb_release -a
LSB Version:    :base-4.0-amd64:base-4.0-noarch:core-4.0-amd64:core-4.0-noarch:graphics-4.0-amd64:graphics-4.0-noarch:printing-4.0-amd64:printing-4.0-noarch
Distributor ID: CentOS
Description:    CentOS release 6.6 (Final)
Release:        6.6
Codename:       Final
```
- Nix version: (run `nix-env --version`)
```
| nix-env --version
nix-env (Nix) 1.12pre4663_1b5b654
```
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
| nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09pre-git"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17113
