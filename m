From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linker errors in haskell.packages.ghc7103.generic-deriving
Date: Thu, 21 Jul 2016 22:44:59 +0000
Message-ID: <15916.c234406671@nixpkgs.nixlore.dev>
In-Reply-To: <15916@nixpkgs.nixlore.dev>
References: <15916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15916#issuecomment-234406671
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to reproduce the issue on the latest master but got a different error during building of `haskell.packages.ghc7103.generic-deriving`:

```
Building generic-deriving-1.10.6...
Preprocessing library generic-deriving-1.10.6...
[ 1 of 19] Compiling Paths_generic_deriving ( dist/build/autogen/Paths_generic_deriving.hs, dist/build/Paths_generic_deriving.o )
[ 2 of 19] Compiling Generics.Deriving.TH.Internal ( src/Generics/Deriving/TH/Internal.hs, dist/build/Generics/Deriving/TH/Internal.o )
[ 3 of 19] Compiling Generics.Deriving.TH.Pre4'9 ( src/Generics/Deriving/TH/Pre4'9.hs, dist/build/Generics/Deriving/TH/Pre4'9.o )
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __1.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __2.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __3.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __4.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __5.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __6.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __7.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __8.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __9.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __10.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __11.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __12.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __13.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __14.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __15.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __16.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __17.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __18.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __19.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __20.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __21.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __22.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __23.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __24.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __25.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __26.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __27.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __28.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __29.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __30.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __31.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __32.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __33.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __34.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __35.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __36.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __37.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __38.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __39.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __40.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __41.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __42.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __43.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __44.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __45.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __46.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __47.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __48.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __49.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __50.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __51.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __52.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __53.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __54.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __55.o
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find /tmp/nix-build-generic-deriving-1.10.6.drv-0/generic-deriving-1.10.6/dist/build/Generics/Deriving/TH/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find __56.o
collect2: error: ld returned 1 exit status
'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9
builder for ‘/nix/store/24iv4ci3cdpkf6wkb83z4mnpkmfv7ich-generic-deriving-1.10.6.drv’ failed with exit code 1
error: build of ‘/nix/store/24iv4ci3cdpkf6wkb83z4mnpkmfv7ich-generic-deriving-1.10.6.drv’ failed
```
