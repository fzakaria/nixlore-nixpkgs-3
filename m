From: "albertov" <albertov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can no longer build GHC with Musl
Date: Sun, 10 Mar 2019 11:07:11 +0000
Message-ID: <57238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57238
X-GitHub-Login: albertov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC can no longer be built with the Musl libc because the `ghc822Binary` compiler needed to bootstrap no longer passes the install test. This prevents fully static executables from being produced with this tool chain.

I've `git bisect`ed and 0450d28a (cc @dtzWill) was the commit that introduced the regression. To reproduce:
```sh
$ NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/0450d28a.tar.gz nix-build '<nixpkgs>' -A pkgsMusl.haskell.compiler.ghc822Binary --no-out-link
(....)
running install tests
[1 of 1] Compiling Main             ( main.hs, main.o )
Linking main ...
/nix/store/wvj2kzhypkkwqx6qjcghm60bz6pqlqzz-binutils-2.31.1/bin/ld: /nix/store/f0061cv30fk6d2lxrivakbwqk0fqvlgp-ghc-8.2.2-binary/lib/ghc-8.2.2/rts/libHSrts.a(Hpc.o): in function `startupHpc':

/home/ben/bin-dist-8.2.2-Linux/ghc/rts/Hpc.c:214:0: error:
     undefined reference to `__strdup'
collect2: error: ld returned 1 exit status
`gcc' failed in phase `Linker'. (Exit code: 1)
builder for '/nix/store/i3s9a1zpma6pscf6xdi91r4h0hvyy87a-ghc-8.2.2-binary.drv' failed with exit code 1
error: build of '/nix/store/i3s9a1zpma6pscf6xdi91r4h0hvyy87a-ghc-8.2.2-binary.drv' failed
```
The previous commit, b262be32, works:
```sh
NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/b262be32.tar.gz nix-build '<nixpkgs>' -A pkgsMusl.haskell.compiler.ghc822Binary --no-out-link
(...)
running install tests
[1 of 1] Compiling Main             ( main.hs, main.o )
Linking main ...
compilation ok
/nix/store/pxd37xckl30yfky2rbj3a7bhz9fgvjkl-ghc-8.2.2-binary
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57238
