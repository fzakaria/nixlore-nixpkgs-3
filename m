From: "stepcut" <stepcut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcWithPackages fail with ghcjs-ng because it can't write to /nix/store
Date: Fri, 15 Jun 2018 14:53:16 +0000
Message-ID: <42070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42070
X-GitHub-Login: stepcut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `nix-shell` with `ghcWithPackages` and `ghcjs-ng` the build fails when trying to write to a `package.conf.d` in the `/nix/store`

```
 $  nix-shell -p 'pkgs.haskell.packages.ghcjs.ghcWithPackages (p: with p; [ vector ])'
these derivations will be built:
  /nix/store/nfs76nmkz0b5d2i4v0986j96hgqswh5j-ghcjs-with-packages.drv
building path(s) ‘/nix/store/il2rhydf6s3m9m3nbsw40b7ryxl7217q-ghcjs-with-packages’
/nix/store/rfmp13bbc8dxfqgr2a95yc1z6wnw4kg4-vector-0.12.0.1/nix-support:
propagated-build-inputs: /nix/store/ikk56wh0l903cwh1kjpdim2af1zhc7fk-primitive-0.6.3.0/nix-support/propagated-build-inputs
ghcjs-pkg: Couldn't open database /nix/store/il2rhydf6s3m9m3nbsw40b7ryxl7217q-ghcjs-with-packages/lib/ghcjs-8.2.0.1/package.conf.d for modification: /nix/store/il2rhydf6s3m9m3nbsw40b7ryxl7217q-ghcjs-with-packages/lib/ghcjs-8.2.0.1/package.conf.d: getDirectoryContents:openDirStream: does not exist (No such file or directory)
builder for ‘/nix/store/nfs76nmkz0b5d2i4v0986j96hgqswh5j-ghcjs-with-packages.drv’ failed with exit code 1
error: build of ‘/nix/store/nfs76nmkz0b5d2i4v0986j96hgqswh5j-ghcjs-with-packages.drv’ failed
/Users/stepcut/.nix-profile/bin/nix-shell: failed to build all dependencies
```

It works fine if the list of packages is empty or only contains packages that are normally in the environment.

```
stepcut@join-us ~/nixpkgs-channels-head> nix-shell -p 'pkgs.haskell.packages.ghcjs.ghcWithPackages (p: with p; [ containers time pretty    ])'

[nix-shell:~/nixpkgs-channels-head]$ 
```

Oddly enough, if you run `nix-shell` in the `nix-shell` it does not produce an error, but it also does not actually include the package,

```
stepcut@join-us ~/nixpkgs-channels-head> nix-shell -p 'pkgs.haskell.packages.ghcjs.ghcWithPackages (p: with p; [ ])'

[nix-shell:~/nixpkgs-channels-head]$ nix-shell -p 'pkgs.haskell.packages.ghcjs.ghcWithPackages (p: with p; [ vector ])'

\[\][nix-shell:~/nixpkgs-channels-head]$\[\] ghcjs-pkg list
/nix/store/6wns9qz5xk2zwgjngjrai4bb1rk5dgiw-ghcjs/libexec/package.conf.d
    Cabal-2.0.1.0
    array-0.5.2.0
    base-4.10.1.0
    binary-0.8.5.1
    bytestring-0.10.8.2
    containers-0.5.10.2
    deepseq-1.4.3.0
    directory-1.3.0.2
    filepath-1.4.1.2
    (ghc-8.2.2)
    ghc-boot-8.2.2
    ghc-boot-th-8.2.2
    ghc-prim-0.5.1.1
    ghci-8.2.2
    ghcjs-prim-0.1.1.0
    ghcjs-th-0.1.0.0
    integer-gmp-1.0.1.0
    pretty-1.1.3.3
    process-1.6.1.0
    rts-1.0
    template-haskell-2.12.0.0
    time-1.8.0.2
    transformers-0.5.2.0
    unix-2.7.2.2


\[\][nix-shell:~/nixpkgs-channels-head]$\[\] 
```

No idea if this is related to https://github.com/NixOS/nixpkgs/issues/42032

system: "x86_64-darwin"
host os: Darwin Kernel Version 16.7.0, Sierra
multi-user?: no
version: nix-env (Nix) 1.11.4
nixpkgs: nixpkgs-channels, commit 4c7e5c2f209777ee46bbcdcbe2d7ccaa8fb53c33

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42070
