From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unbreak haskellPackages.bitset
Date: Mon, 27 May 2019 13:28:21 +0000
Message-ID: <62118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62118
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to use http://hackage.haskell.org/package/bitset in my program but it fails with
```
these derivations will be built:
  /nix/store/rkc0b0cpaaazzq6lnd9dl60vg3ik3g0r-bitset-1.4.8.drv
  /nix/store/66spfy08yf7dwh2svp4rxqdnq6x2ida9-hoogle-local-0.1.drv
  /nix/store/0j7j9flmj65bcq3phibijwmsr09yy2lz-ghc-8.6.4-with-packages.drv
these paths will be fetched (0.01 MiB download, 0.01 MiB unpacked):
  /nix/store/i1wk5a1pjdw8dyr2cn58qrc5layk5f4d-bitset-1.4.8.tar.gz
copying path '/nix/store/i1wk5a1pjdw8dyr2cn58qrc5layk5f4d-bitset-1.4.8.tar.gz' from 'https://cache.nixos.org'...
building '/nix/store/rkc0b0cpaaazzq6lnd9dl60vg3ik3g0r-bitset-1.4.8.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/zqqbh40bpbw2j2v4phb948bpvsl76wpd-ghc-8.6.4.
unpacking sources
unpacking source archive /nix/store/i1wk5a1pjdw8dyr2cn58qrc5layk5f4d-bitset-1.4.8.tar.gz
source root is bitset-1.4.8
setting SOURCE_DATE_EPOCH to timestamp 1394469221 of file bitset-1.4.8/tests/Tests.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )

Setup.hs:38:24: error: [-Wdeprecations, -Werror=deprecations]
    In the use of ‘die’ (imported from Distribution.Simple.Utils):
    Deprecated: "Messages thrown with die can't be controlled with Verbosity; use die' instead, or dieNoVerbosity if Verbosity truly is not available"
   |
38 |             Nothing -> die "Failed to find GCC!"
   |                        ^^^

```
triggered on the line https://github.com/lambda-llama/bitset/blob/55c5af3bbaa0a394bac98a37c3be20351ebfc2a6/Setup.hs#L41

Seems like this is part of the standard:
http://hackage.haskell.org/package/Cabal-2.4.1.0/docs/Distribution-Simple-Program-Types.html#g:2

I've added 
```
  bitset = overrideCabal (super.bitset) (drv: {
      preCompileBuildDriver = ''
         setupCompileFlags+=" --with-gcc=${pkgs.gcc}/bin/gcc"
       '';
   });
```
in pkgs/development/haskell-modules/configuration-common.nix with the hope of fixing this but --with-gcc doesn't seem like a valid option. any idea ?

### Steps to reproduce
`nix-shell -p haskellPackages.bitset ~/nixpkgs`


## Technical details

current unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62118
