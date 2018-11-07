From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell `gtkglext` package needs undeclared system dependencies
Date: Wed, 07 Nov 2018 01:41:23 +0000
Message-ID: <49849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49849
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`haskell.packages.….gtkglext` doesn't build unless I add these packages to its build dependencies:

```
pkgs.gtk2.dev pkgs.libGLU.dev pkgs.xorg.libSM.dev pkgs.xorg.libICE.dev pkgs.xorg.libXt.dev pkgs.xorg.libXmu.dev
```

### Steps to reproduce

Try using the Haskell gtkglext package as a dependency.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0, NixOS, 19.03.git.e2a56a4 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1pre6377_954d1f4d`
 - channels(root): `"nixos-17.09.3269.14f9ee66e63"`
 - nixpkgs: `/home/shana/programming/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49849
