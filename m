From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHCJS: no Cabal in the global package database
Date: Tue, 19 Dec 2017 15:04:17 +0000
Message-ID: <32847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32847
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am trying to use haskell's `stack` build tool with the `ghcjs` compiler. I want to run `stack` in a nix-shell where the compiler is provided. Unfortunately stack assumes that the `Cabal` library is bundled with the compiler, but in the case of the nix-built ghcjs the library is not present in the global package database.

I have tried to modify some of the values from [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/ghcjs/head.nix#L22) by adding `Cabal`, but this doesn't help. The changes to [this passthru](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/ghcjs/base.nix#L171) are not reflected (though I think that's the point of passthrus).

### Steps to reproduce

```
$ nix-shell -p pkgs.haskell.compiler.ghcjsHEAD
$ ghcjs-pkg list
/nix/store/myd6g72gjvyzv3r33xgc9lhl1lm7i598-ghcjs-0.2.020170323/lib/ghcjs-0.2.020170323/package.conf.d
    array-0.5.1.1
    base-4.9.0.0
    binary-0.8.3.0
    bytestring-0.10.8.1
    containers-0.5.7.1
    deepseq-1.4.2.0
    directory-1.2.6.2
    filepath-1.4.1.1
    ghc-8.0.1
    ghc-boot-8.0.1
    ghc-boot-th-8.0.1
    ghc-prim-0.5.0.0
    ghci-8.0.1
    ghcjs-prim-0.1.0.0
    ghcjs-th-0.1.0.0
    integer-gmp-1.0.0.1
    pretty-1.1.3.3
    primitive-0.6.1.0
    process-1.4.2.0
    rts-1.0
    template-haskell-2.11.0.0
    time-1.6.0.1
    transformers-0.5.2.0
    unix-2.7.2.0
```

## Technical details

In the same shell as above:

```
$ nix-info -m
/nix/store/5281pbsvc17213say21142q6swfqyxp0-nix-info/bin/nix-info: line 69: nix-instantiate: command not found
 - system: `0`
 - host os: `Linux 4.4.0-98-generic, Ubuntu, 16.04.3 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `yes`
/nix/store/5281pbsvc17213say21142q6swfqyxp0-nix-info/bin/nix-info: line 167: nix-env: command not found
 - version: `0`
/nix/store/5281pbsvc17213say21142q6swfqyxp0-nix-info/bin/nix-info: line 69: nix-instantiate: command not found
```

Nixpkgs sourced from:

``` json
{
  "owner": "NixOS",
  "repo": "nixpkgs",
  "rev": "0bb77b83e66b852c699db2522e6116c03450552d",
  "sha256": "14qxxvkwyj2ayxj9ckj964m36hsd910nwvf4qi518yvq4sbr4l6r"
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32847
