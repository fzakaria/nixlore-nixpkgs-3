From: "dmjio" <dmjio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hmatrix: broken libgfortran linkage
Date: Sat, 24 Nov 2018 21:38:52 +0000
Message-ID: <30867.c441397426@nixpkgs.nixlore.dev>
In-Reply-To: <30867@nixpkgs.nixlore.dev>
References: <30867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30867#issuecomment-441397426
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this as well (calling `stack ghci` with `hmatrix`). It appears `liblapack` in `nixpkgs` no longer has shared objects (if it ever did)? See below.

@Fuuzetsu, adding `gfortran.cc.lib` works well, but then this error arises
```
$ stack ghci
<command line>: can't load .so/.DLL for: liblapack.so 
  (liblapack.so: cannot open shared object file: No such file or directory)
```
```
tree /nix/store/pk0qn3xg3awg1354lm4xjl5nhxyi0dll-liblapack-3.8.0
`-- lib
    |-- cmake
    |   `-- lapack-3.8.0
    |       |-- lapack-config-version.cmake
    |       |-- lapack-config.cmake
    |       |-- lapack-targets-release.cmake
    |       `-- lapack-targets.cmake
    |-- libblas.a
    |-- liblapack.a
    `-- pkgconfig
        |-- blas.pc
        `-- lapack.pc
```
*EDIT*: Upon further inspection into the derivation, I see I can override and add shared libs.
```nix
{ config ? {                                                                                                                                   
    allowUnfree = true;                                                                                                                        
    packageOverrides = pkgs: {                                                                                                                 
      liblapack = pkgs.liblapack.override { shared = true; };                                                                                  
    };                                                                                                                                         
  }                                                                                                                                            
, json ? builtins.fromJSON (builtins.readFile ./nixpkgs.json)                                                                                  
, pkgs ? with json; import (builtins.fetchTarball {                                                                                            
    url = "https://github.com/NixOS/nixpkgs/archive/${rev}.tar.gz";                                                                            
    inherit sha256;                                                                                                                            
  }) { inherit config; }                                                                                                                       
, compiler ? "ghc844"                                                                                                                          
}:                  
```
cc @Fuuzetsu disregard please :)
