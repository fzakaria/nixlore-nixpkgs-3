From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcWithPackages fails for ghcjs-ng
Date: Thu, 14 Jun 2018 18:28:34 +0000
Message-ID: <42032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42032
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to enter a `nix-shell` using `ghcWithPackages` fails for the ghcjs-ng derivations (8.2 and 8.4) with errors like the following:

```
building '/nix/store/05qi9d7am25xpwgy8mk304npmqad18a0-ghcjs-8.4.0.1-with-packages.drv'...
There are problems in package dlist-0.8.0.4:
  dependency "base-4.11.1.0-5Kf3GqzZBK3J87Uu7pRIno" doesn't exist
  dependency "deepseq-1.4.3.0-42XnsAVec7XA2IheMXu1r7" doesn't exist

The following packages are broken, either because they have a problem
listed above, or because they depend on a broken package.
dlist-0.8.0.4
```

In this case I tried `haskell.packages.ghcjs84.ghcWithPackages(pkgs: [pkgs.dlist])` but the issue seems to appear for all packages I tried (but it doesn’t happen if the list of packages is empty).

### Steps to reproduce

Run the following command
```
nix-build -E 'with import (builtins.fetchTarball { url = "https://github.com/NixOS/nixpkgs/archive/3e3a9e661d7ef83f9dfc26d948a12f8ee1334f6d.tar.gz"; sha256 = "07rhxdig4l0xlpwdg4z0vsz4k3gvkd32bzi13mymv4mn9hbqwb4w"; }) {}; haskell.packages.ghcjs84.ghcWithPackages (pkgs: [pkgs.dlist])'
```


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.13-2-ARCH, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixpkgs-18.09pre140156.0e6fb50954b"`
 - channels(moritz): `""`
 - nixpkgs: `/home/moritz/code/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42032
