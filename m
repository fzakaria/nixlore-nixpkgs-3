From: "pahebert" <pahebert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RclusTool installation freezes
Date: Mon, 11 May 2020 12:35:10 +0000
Message-ID: <87598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87598
X-GitHub-Login: pahebert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The installation of the package **RclusTool** freezes just after this message:

>   ** byte-compile and prepare package for lazy loading

**To Reproduce**

Steps to reproduce the behavior:

> nix-shell -p pkgs.rPackages.RclusTool

**Additional context**

I am the main maintainer of this package.

- This issue may be related to the fact that our package requires a X server (issue already noticed with mac os X).
- I have some difficulties to build the package with Nixos.This may be related too :

> cat RclusTool.Rcheck/00install.out
> * installing *source* package ‘RclusTool’ ...
> ** using staged installation
> ** R
> ** inst
> ** byte-compile and prepare package for lazy loading
> Error in loadNamespace(j <- i[[1L]], c(lib.loc, .libPaths()), versionCheck = vI[[j]]) :
>   there is no package called ‘lattice’
> Calls: <Anonymous> ... loadNamespace -> withRestarts -> withOneRestart -> doWithOneRestart
> Exécution arrêtée
> ERROR: lazy loading failed for package ‘RclusTool’
> * removing ‘/home/hebert/programmation/R/RclusTool/RclusTool.Rcheck/RclusTool’

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.03.1619.ab3adfe1c76 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1619.ab3adfe1c76"`
 - channels(hebert): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87598
