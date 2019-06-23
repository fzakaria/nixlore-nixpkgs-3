From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stack2nix build broken
Date: Sun, 23 Jun 2019 14:46:19 +0000
Message-ID: <63691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63691
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bisected down to this range of revisions, so cc @peti, @Infinisil :

```
*   61508b5d92d (refs/bisect/bad) Merge pull request #63001 from Infinisil/update/ghcHEAD
|\  
| * c382915e281 haskell.compiler.ghcHEAD: 20190115 -> 20190601
* |   d9d29d9115b Merge pull request #63129 from jabranham/r-git2r
|\ \  
| * | 00b202e34a2 rPackages.git2r: Use system libgit2
* | | b30b8f9f699 haskell-stack: fix the build some more
* | | d7ddf86d2ae pandoc: disable test suite to fix the build
|/ /  
* | 21fdd139680 hackage-packages.nix: automatic Haskell package set update
* | 9b68353c728 haskell-stack: add plenty of overrides to fix the build in LTS-13.x
* | c2e65c0186e all-cabal-hashes: update to Hackage at 2019-06-14T00:22:02Z
* | 4b3e62d561d hackage2nix: update list of broken builds
* | a8a43ab9eda pandoc: update build dependency version for the new 2.7.3 release
* | 9df1e349e8b (HEAD) hackage2nix: disable broken builds to fix Hydra evaluation
* | af37181eedc haskell-ip: use version 1.5.x to fix the build
* | e1126316d72 haskell-constraints-deriving: disable test suite to fix the build
* | 0a253d7043e haskell-cryptol: update overrides for new sbv version
* | caeebbb5f71 haskell-hslua-module-system: re-enable the build; it succeeds fine now
* | 65ca963e0bf haskell-tasty-lua: disable test suite to fix the build
* | 142b8b510c0 haskell-hlint: use the latest ghc-lib-parser version
* | 09b0c366472 haskell-pandoc: update overrides for latest version
* | bb5ef7900dc hackage-packages.nix: automatic Haskell package set update
* | c0c65d67176 LTS Haskell 13.25
o | b8c827c2660 (refs/bisect/good-b8c827c2660f9ee63b905ccddbfa794b410d86b9) fuse3: 3.5.0 -> 3.6.1
 /  
o 0e1d92260a2 Merge pull request #62968 from bachp/gitlab-runner-11.11.2
```

officially marked broken in 7a569985214906d618ed4b2ad4f0629842cc2ec2

build fails with:

```
Using Cabal-2.4.0.1 compiled by ghc-8.6
Using compiler: ghc-8.6.5
Using install prefix:
/nix/store/cswq5ig2f3jl9l2wcip3glfmsdfp28bf-stack2nix-0.2.3
Executables installed in:
/nix/store/cswq5ig2f3jl9l2wcip3glfmsdfp28bf-stack2nix-0.2.3/bin
Libraries installed in:
/nix/store/cswq5ig2f3jl9l2wcip3glfmsdfp28bf-stack2nix-0.2.3/lib/ghc-8.6.5/x86_64-linux-ghc-8.6.5/stack2nix-0.2.3-BK4PWjh7xCKKuz2o4oiJjE
Dynamic Libraries installed in:
/nix/store/cswq5ig2f3jl9l2wcip3glfmsdfp28bf-stack2nix-0.2.3/lib/ghc-8.6.5/x86_64-linux-ghc-8.6.5
Private executables installed in:
/nix/store/cswq5ig2f3jl9l2wcip3glfmsdfp28bf-stack2nix-0.2.3/libexec/x86_64-linux-ghc-8.6.5/stack2nix-0.2.3
Data files installed in:
/nix/store/cswq5ig2f3jl9l2wcip3glfmsdfp28bf-stack2nix-0.2.3/share/x86_64-linux-ghc-8.6.5/stack2nix-0.2.3
Documentation installed in:
/nix/store/cswq5ig2f3jl9l2wcip3glfmsdfp28bf-stack2nix-0.2.3/share/doc/x86_64-linux-ghc-8.6.5/stack2nix-0.2.3
Configuration files installed in:
/nix/store/cswq5ig2f3jl9l2wcip3glfmsdfp28bf-stack2nix-0.2.3/etc
No alex found
Using ar found on system at:
/nix/store/zizh5qzhcn4wzm06z99297ckalwrrpfk-binutils-2.31.1/bin/ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 7.4.0 given by user at:
/nix/store/7nvy9l5jcp1c6z6n96l1a5x1bwbvamqn-gcc-wrapper-7.4.0/bin/gcc
Using ghc version 8.6.5 found on system at:
/nix/store/8b732fcj71j3mxp99g8104q9r88m5can-ghc-8.6.5/bin/ghc
Using ghc-pkg version 8.6.5 found on system at:
/nix/store/8b732fcj71j3mxp99g8104q9r88m5can-ghc-8.6.5/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.22.0 found on system at:
/nix/store/8b732fcj71j3mxp99g8104q9r88m5can-ghc-8.6.5/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/8b732fcj71j3mxp99g8104q9r88m5can-ghc-8.6.5/bin/hpc
Using hsc2hs version 0.68.5 found on system at:
/nix/store/8b732fcj71j3mxp99g8104q9r88m5can-ghc-8.6.5/bin/hsc2hs
No hscolour found
No jhc found
Using ld found on system at:
/nix/store/q91askppkv5sph6swscbiy3r613cv7xg-binutils-wrapper-2.31.1/bin/ld
No pkg-config found
Using runghc version 8.6.5 found on system at:
/nix/store/8b732fcj71j3mxp99g8104q9r88m5can-ghc-8.6.5/bin/runghc
Using strip version 2.31 found on system at:
/nix/store/zizh5qzhcn4wzm06z99297ckalwrrpfk-binutils-2.31.1/bin/strip
Using tar found on system at:
/nix/store/lxyzb5ijv5rijj6lfykhr5lhgcx3jlcw-gnutar-1.32/bin/tar
No uhc found
*** abort because of serious configure-time warning from Cabal
builder for '/nix/store/pbmkhpcfpg8sdsfal5z0sm5yq1fg9qpl-stack2nix-0.2.3.drv' failed with exit code 1
error: build of '/nix/store/pbmkhpcfpg8sdsfal5z0sm5yq1fg9qpl-stack2nix-0.2.3.drv' failed
```

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.46, NixOS, 19.09.git.553e9a7 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-16.03.1299.a8e0739"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63691
