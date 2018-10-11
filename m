From: "aKriJcz" <aKriJcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haddock-library fails due to invalid cabal file?
Date: Thu, 11 Oct 2018 21:14:21 +0000
Message-ID: <43638.c429120820@nixpkgs.nixlore.dev>
In-Reply-To: <43638@nixpkgs.nixlore.dev>
References: <43638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43638#issuecomment-429120820
X-GitHub-Login: aKriJcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I have exactly same problem. I tried to set up my environment to GHC 8.2.2 by changing haskellPackages to ghc822. If I try to compile haddock-library sources with cabal 2.2.0.0 by hand, everything works normally.

```
% sudo nixos-rebuild switch -j 1
... output omitted ...
building '/nix/store/jg11ns87cy5qz9sjrlqzlz2ajyvrdjlj-haddock-library-1.5.0.1.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/sfzz2izjjzjf5zjaz77vp41ay12i55gq-ghc-8.2.2.
ignoring (possibly broken) abi-depends field for packages
unpacking sources
unpacking source archive /nix/store/m19zmc1vfgvj1wdb8sacgkanpd7j73gn-haddock-library-1.5.0.1.tar.gz
source root is haddock-library-1.5.0.1
setting SOURCE_DATE_EPOCH to timestamp 1520502800 of file haddock-library-1.5.0.1/vendor/attoparsec-0.13.1.0/LICENSE
patching sources
Run jailbreak-cabal to lift version restrictions on build inputs.
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/z6hvnji7bqadyk6klp70fywlmajvr930-haddock-library-1.5.0.1 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --disable-executable-dynamic --disable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/s2n99784krxl91mfw3cnn9ylbb5fjvkx-ncurses-6.1/lib --extra-lib-dirs=/nix/store/rxaclc3vhxbzgfllv7601i85z854h48a-gmp-6.1.2/lib
CallStack (from HasCallStack):
  dieWithLocation', called at libraries/Cabal/Cabal/Distribution/PackageDescription/Parse.hs:595:9 in Cabal-2.0.1.0:Distribution.PackageDescription.Parse
  action, called at libraries/Cabal/Cabal/Distribution/Utils/Generic.hs:263:35 in Cabal-2.0.1.0:Distribution.Utils.Generic
  withUTF8FileContents, called at libraries/Cabal/Cabal/Distribution/PackageDescription/Parse.hs:611:22 in Cabal-2.0.1.0:Distribution.PackageDescription.Parse
  withFileContents', called at libraries/Cabal/Cabal/Distribution/PackageDescription/Parse.hs:592:3 in Cabal-2.0.1.0:Distribution.PackageDescription.Parse
  readAndParseFile, called at libraries/Cabal/Cabal/Distribution/PackageDescription/Parse.hs:611:5 in Cabal-2.0.1.0:Distribution.PackageDescription.Parse
  readGenericPackageDescription, called at libraries/Cabal/Cabal/Distribution/Simple.hs:243:19 in Cabal-2.0.1.0:Distribution.Simple
  confPkgDescr, called at libraries/Cabal/Cabal/Distribution/Simple.hs:209:33 in Cabal-2.0.1.0:Distribution.Simple
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:174:19 in Cabal-2.0.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:119:27 in Cabal-2.0.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: ./haddock-library.cabal:5: Parse of field 'license-file' failed.
builder for '/nix/store/jg11ns87cy5qz9sjrlqzlz2ajyvrdjlj-haddock-library-1.5.0.1.drv' failed with exit code 1
building '/nix/store/5f6kkgwc5f48k9b32ki3z083g0darkmb-hint-0.8.0.drv'...
cannot build derivation '/nix/store/6q1rp0iq759s24zw4nxm1d741mhm2b04-pandoc-2.2.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fklyv27dwsiadm6z23x24jr8z58vnjd5-xen-4.8.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s7j5qdv7xh7naajrssi6ckfybxw5h3j6-libvirt-glib-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7gv3s3psgnmf83iw25cgkx2ps2n6wz9n-virt-manager-1.5.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7nm7nc0akpk6p4ymdqirk5hz9jw6spv5-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0phjyzzzsa2xxa92xda6gj83y6cgbyng-nixos-system-the_nix_tcz-18.09.812.8cfce968b1a.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0phjyzzzsa2xxa92xda6gj83y6cgbyng-nixos-system-the_nix_tcz-18.09.812.8cfce968b1a.drv' failed
```

System Information
===

```
% nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09.812.8cfce968b1a (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(jirka): `"nixpkgs-19.03pre154487.0a7e258012b"`
 - channels(root): `"nixos-18.09.812.8cfce968b1a"`
 - nixpkgs: `/home/jirka/.nix-defexpr/channels/nixpkgs`
```

```
packageOverrides = super: let self = super.pkgs; in rec {
  ... output omitted ...
  haskellPackages = self.haskell.packages.ghc822;
}
```
