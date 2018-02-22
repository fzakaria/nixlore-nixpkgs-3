From: "SquircleSpace" <SquircleSpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Depending on a lisp package in lispPackages doesn't make the package's asd files available to ASDF
Date: Thu, 22 Feb 2018 02:22:06 +0000
Message-ID: <35306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35306
X-GitHub-Login: SquircleSpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a simple derivation that depends on some lispPackages.  Here's a distilled version.

```
# default.nix
{ pkgs ? import ../nixpkgs {} }:
pkgs.stdenv.mkDerivation rec {
  name = "test";
  src = ./.;
  env = pkgs.buildEnv { name = name; paths = buildInputs; };
  buildInputs = [
    pkgs.lispPackages.fset
    sbcl
  ];
  LD_LIBRARY_PATH = "${pkgs.stdenv.lib.makeLibraryPath buildInputs}";
}
```

Before 4db842f465f06f16a64eb2651cd863b5b44b2b74, I could run nix-shell and the following command would work.

```
sbcl --eval '(require :asdf)' --eval '(asdf:load-system :fset)'
```

Post 4db842f465f06f16a64eb2651cd863b5b44b2b74, the above command does not successfully load fset. 

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 17.09.2968.b34a5f6d874 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(brad): `""`
 - channels(root): `"nixos-17.09.2968.b34a5f6d874"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35306
