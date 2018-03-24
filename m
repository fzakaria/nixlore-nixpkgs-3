From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-gi Haskell package fails to build
Date: Sat, 24 Mar 2018 05:11:59 +0000
Message-ID: <37724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37724
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `haskell-gi` Haskell package is failing to build because its doctests can't find `libgirepository-1.0.so`.

### Steps to reproduce

Here is how I am testing this, and the output it produces (note that I am using the nixpkgs repo at commit 50d41bb624941dd1):
```sh
$ NIX_PATH="/path/to/dir-containing-nixpkgs" nix-shell -p "haskell.packages.ghc841.ghcWithPackages (pkgs: [pkgs.haskell-gi])"
these derivations will be built:
  /nix/store/kwsj7b80mx91fy6ssgfxq3acxascddgf-haskell-gi-0.21.0.drv
  /nix/store/i2hs8sd7mis8bj6cwgyqlkkmnka87ylx-ghc-8.4.1-with-packages.drv
building path(s) ‘/nix/store/w30230wwi57dzpfpbfplaa0r649k593f-haskell-gi-0.21.0-doc’, ‘/nix/store/xm5l1bg04338jfdaynr1xhn9xsrkjm9j-haskell-gi-0.21.0’
setupCompilerEnvironmentPhase
Build with /nix/store/8cdbwmwrlx4hxnpvil2ddmnk7y2bki4s-ghc-8.4.1.
unpacking sources
unpacking source archive /nix/store/wbir3pc5k5sjaan5rvcmafzzf9lbzhgy-source
source root is source
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-haskell-gi-0.21.0.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-haskell-gi-0.21.0.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/xm5l1bg04338jfdaynr1xhn9xsrkjm9j-haskell-gi-0.21.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/w30230wwi57dzpfpbfplaa0r649k593f-haskell-gi-0.21.0-doc/share/doc --with-gcc=gcc --package-db=/tmp/nix-build-haskell-gi-0.21.0.drv-0/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=all-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/s8c50k081m5xdc2lxz0dwimsnm74rlnb-ncurses-6.1/lib --extra-lib-dirs=/nix/store/7fd1hqfrw1w0csfiv3sic09dhcszgbcc-gmp-6.1.2/lib --extra-lib-dirs=/nix/store/s8c50k081m5xdc2lxz0dwimsnm74rlnb-ncurses-6.1/lib --extra-include-dirs=/nix/store/slggzv99kinwm4c2lm7wfmifh8y69l7r-glib-2.56.0-dev/include --extra-lib-dirs=/nix/store/slggzv99kinwm4c2lm7wfmifh8y69l7r-glib-2.56.0-dev/lib --extra-include-dirs=/nix/store/spxwrxnsf28sq5gdp42xvqac7psvlqya-zlib-1.2.11-dev/include --extra-lib-dirs=/nix/store/spxwrxnsf28sq5gdp42xvqac7psvlqya-zlib-1.2.11-dev/lib --extra-lib-dirs=/nix/store/sghbqqxllij185b0n3i1ckk30yyjng14-zlib-1.2.11/lib --extra-include-dirs=/nix/store/1rh13l22z3j08ikir2bl4v6mldf747l6-libffi-3.2.1-dev/include --extra-lib-dirs=/nix/store/1rh13l22z3j08ikir2bl4v6mldf747l6-libffi-3.2.1-dev/lib --extra-lib-dirs=/nix/store/5mg32439k1lam17dwq9xyk52i4hcwlqy-libffi-3.2.1/lib --extra-include-dirs=/nix/store/wcvs29pzmjxnv5187lrqiskdpslcjdp6-glibc-iconv-2.26-131/include --extra-lib-dirs=/nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib --extra-include-dirs=/nix/store/1q6dzm9j48rlfslq5rki7si16drpgw66-gobject-introspection-1.56.0-dev/include --extra-lib-dirs=/nix/store/1q6dzm9j48rlfslq5rki7si16drpgw66-gobject-introspection-1.56.0-dev/lib --extra-include-dirs=/nix/store/slggzv99kinwm4c2lm7wfmifh8y69l7r-glib-2.56.0-dev/include --extra-lib-dirs=/nix/store/slggzv99kinwm4c2lm7wfmifh8y69l7r-glib-2.56.0-dev/lib --extra-lib-dirs=/nix/store/kds9nbxw280dwkvis99jhidiamwij8db-gobject-introspection-1.56.0/lib
Using Parsec parser
Configuring haskell-gi-0.21.0...
Dependency Cabal >=1.20: using Cabal-2.2.0.0
Dependency attoparsec ==0.13.*: using attoparsec-0.13.2.2
Dependency base >=4.7 && <5: using base-4.11.0.0
Dependency bytestring -any: using bytestring-0.10.8.2
Dependency containers -any: using containers-0.5.11.0
Dependency directory -any: using directory-1.3.1.5
Dependency doctest >=0.8: using doctest-0.15.0
Dependency filepath -any: using filepath-1.4.2
Dependency haskell-gi -any: using haskell-gi-0.21.0
Dependency haskell-gi-base ==0.21.*: using haskell-gi-base-0.21.0
Dependency mtl >=2.2: using mtl-2.2.2
Dependency pretty-show -any: using pretty-show-1.6.16
Dependency process -any: using process-1.6.3.0
Dependency regex-tdfa >=1.2: using regex-tdfa-1.2.3
Dependency safe -any: using safe-0.3.17
Dependency text >=1.0: using text-1.2.3.0
Dependency transformers >=0.3: using transformers-0.5.5.0
Dependency xdg-basedir -any: using xdg-basedir-0.2.2
Dependency xml-conduit >=1.3.0: using xml-conduit-1.8.0
Dependency gobject-introspection-1.0 >=1.32: using version 1.56.0
Dependency gobject-2.0 >=2.32: using version 2.56.0
Source component graph:
    component test:doctests
    component lib
    component exe:haskell-gi dependency lib
Configured component graph:
    component haskell-gi-0.21.0-CEtOwl1daA98I4QduBfQW0-doctests
        include base-4.11.0.0
        include doctest-0.15.0-7VSjpD9w5RBKyc0rHD4gtI
    component haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas
        include base-4.11.0.0
        include haskell-gi-base-0.21.0-8DGRLECDHimDe69xbJU1Ut
        include Cabal-2.2.0.0
        include attoparsec-0.13.2.2-CbwKBHRmVvRE7aHEhCye7H
        include containers-0.5.11.0
        include directory-1.3.1.5
        include filepath-1.4.2
        include mtl-2.2.2
        include transformers-0.5.5.0
        include pretty-show-1.6.16-LnCPzdqyDNi948MfRwF6fs
        include process-1.6.3.0
        include safe-0.3.17-KcPCG3QnCBoB0ttJTZ8WHG
        include bytestring-0.10.8.2
        include xdg-basedir-0.2.2-KLEGxm0ZEeH8NMW2t7LCca
        include xml-conduit-1.8.0-EbMixA7pyVmDWynItRNXql
        include regex-tdfa-1.2.3-CfvIzSuKillGPrE0yHNITm
        include text-1.2.3.0
    component haskell-gi-0.21.0-73kvuzn48ifK0W13x0s8ip-haskell-gi
        include base-4.11.0.0
        include text-1.2.3.0
        include filepath-1.4.2
        include containers-0.5.11.0
        include directory-1.3.1.5
        include pretty-show-1.6.16-LnCPzdqyDNi948MfRwF6fs
        include haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas
        include haskell-gi-base-0.21.0-8DGRLECDHimDe69xbJU1Ut
Linked component graph:
    unit haskell-gi-0.21.0-CEtOwl1daA98I4QduBfQW0-doctests
        include base-4.11.0.0
        include doctest-0.15.0-7VSjpD9w5RBKyc0rHD4gtI
    unit haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas
        include base-4.11.0.0
        include haskell-gi-base-0.21.0-8DGRLECDHimDe69xbJU1Ut
        include Cabal-2.2.0.0
        include attoparsec-0.13.2.2-CbwKBHRmVvRE7aHEhCye7H
        include containers-0.5.11.0
        include directory-1.3.1.5
        include filepath-1.4.2
        include mtl-2.2.2
        include transformers-0.5.5.0
        include pretty-show-1.6.16-LnCPzdqyDNi948MfRwF6fs
        include process-1.6.3.0
        include safe-0.3.17-KcPCG3QnCBoB0ttJTZ8WHG
        include bytestring-0.10.8.2
        include xdg-basedir-0.2.2-KLEGxm0ZEeH8NMW2t7LCca
        include xml-conduit-1.8.0-EbMixA7pyVmDWynItRNXql
        include regex-tdfa-1.2.3-CfvIzSuKillGPrE0yHNITm
        include text-1.2.3.0
        Data.GI.CodeGen.API=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.API,Data.GI.CodeGen.Cabal=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.Cabal,Data.GI.CodeGen.CabalHooks=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.CabalHooks,Data.GI.CodeGen.Callable=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.Callable,Data.GI.CodeGen.Code=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.Code,Data.GI.CodeGen.CodeGen=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.CodeGen,Data.GI.CodeGen.Config=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.Config,Data.GI.CodeGen.Constant=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.Constant,Data.GI.CodeGen.Conversions=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.Conversions,Data.GI.CodeGen.CtoHaskellMap=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.CtoHaskellMap,Data.GI.CodeGen.EnumFlags=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.EnumFlags,Data.GI.CodeGen.Fixups=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.Fixups,Data.GI.CodeGen.GObject=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.GObject,Data.GI.CodeGen.GType=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.GType,Data.GI.CodeGen.GtkDoc=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.GtkDoc,Data.GI.CodeGen.Haddock=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.Haddock,Data.GI.CodeGen.Inheritance=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.Inheritance,Data.GI.CodeGen.LibGIRepository=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.LibGIRepository,Data.GI.CodeGen.ModulePath=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.ModulePath,Data.GI.CodeGen.OverloadedLabels=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.OverloadedLabels,Data.GI.CodeGen.OverloadedMethods=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.OverloadedMethods,Data.GI.CodeGen.OverloadedSignals=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.OverloadedSignals,Data.GI.CodeGen.Overrides=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.Overrides,Data.GI.CodeGen.PkgConfig=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.PkgConfig,Data.GI.CodeGen.ProjectInfo=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.ProjectInfo,Data.GI.CodeGen.Properties=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.Properties,Data.GI.CodeGen.Signal=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.Signal,Data.GI.CodeGen.Struct=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.Struct,Data.GI.CodeGen.SymbolNaming=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.SymbolNaming,Data.GI.CodeGen.Transfer=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.Transfer,Data.GI.CodeGen.Type=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.Type,Data.GI.CodeGen.Util=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.CodeGen.Util,Data.GI.GIR.Alias=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Alias,Data.GI.GIR.Allocation=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Allocation,Data.GI.GIR.Arg=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Arg,Data.GI.GIR.BasicTypes=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.BasicTypes,Data.GI.GIR.Callable=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Callable,Data.GI.GIR.Callback=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Callback,Data.GI.GIR.Constant=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Constant,Data.GI.GIR.Deprecation=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Deprecation,Data.GI.GIR.Documentation=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Documentation,Data.GI.GIR.Enum=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Enum,Data.GI.GIR.Field=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Field,Data.GI.GIR.Flags=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Flags,Data.GI.GIR.Function=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Function,Data.GI.GIR.Interface=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Interface,Data.GI.GIR.Method=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Method,Data.GI.GIR.Object=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Object,Data.GI.GIR.Parser=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Parser,Data.GI.GIR.Property=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Property,Data.GI.GIR.Repository=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Repository,Data.GI.GIR.Signal=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Signal,Data.GI.GIR.Struct=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Struct,Data.GI.GIR.Type=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Type,Data.GI.GIR.Union=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.Union,Data.GI.GIR.XMLUtils=haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas:Data.GI.GIR.XMLUtils
    unit haskell-gi-0.21.0-73kvuzn48ifK0W13x0s8ip-haskell-gi
        include base-4.11.0.0
        include text-1.2.3.0
        include filepath-1.4.2
        include containers-0.5.11.0
        include directory-1.3.1.5
        include pretty-show-1.6.16-LnCPzdqyDNi948MfRwF6fs
        include haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas
        include haskell-gi-base-0.21.0-8DGRLECDHimDe69xbJU1Ut
Ready component graph:
    definite haskell-gi-0.21.0-CEtOwl1daA98I4QduBfQW0-doctests
        depends base-4.11.0.0
        depends doctest-0.15.0-7VSjpD9w5RBKyc0rHD4gtI
    definite haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas
        depends base-4.11.0.0
        depends haskell-gi-base-0.21.0-8DGRLECDHimDe69xbJU1Ut
        depends Cabal-2.2.0.0
        depends attoparsec-0.13.2.2-CbwKBHRmVvRE7aHEhCye7H
        depends containers-0.5.11.0
        depends directory-1.3.1.5
        depends filepath-1.4.2
        depends mtl-2.2.2
        depends transformers-0.5.5.0
        depends pretty-show-1.6.16-LnCPzdqyDNi948MfRwF6fs
        depends process-1.6.3.0
        depends safe-0.3.17-KcPCG3QnCBoB0ttJTZ8WHG
        depends bytestring-0.10.8.2
        depends xdg-basedir-0.2.2-KLEGxm0ZEeH8NMW2t7LCca
        depends xml-conduit-1.8.0-EbMixA7pyVmDWynItRNXql
        depends regex-tdfa-1.2.3-CfvIzSuKillGPrE0yHNITm
        depends text-1.2.3.0
    definite haskell-gi-0.21.0-73kvuzn48ifK0W13x0s8ip-haskell-gi
        depends base-4.11.0.0
        depends text-1.2.3.0
        depends filepath-1.4.2
        depends containers-0.5.11.0
        depends directory-1.3.1.5
        depends pretty-show-1.6.16-LnCPzdqyDNi948MfRwF6fs
        depends haskell-gi-0.21.0-5eueyz3vWAE9E0rwTQzjas
        depends haskell-gi-base-0.21.0-8DGRLECDHimDe69xbJU1Ut
Using Cabal-2.2.0.0 compiled by ghc-8.4
Using compiler: ghc-8.4.1
Using install prefix:
/nix/store/xm5l1bg04338jfdaynr1xhn9xsrkjm9j-haskell-gi-0.21.0
Executables installed in:
/nix/store/xm5l1bg04338jfdaynr1xhn9xsrkjm9j-haskell-gi-0.21.0/bin
Libraries installed in:
/nix/store/xm5l1bg04338jfdaynr1xhn9xsrkjm9j-haskell-gi-0.21.0/lib/ghc-8.4.1/haskell-gi-0.21.0
Dynamic Libraries installed in:
/nix/store/xm5l1bg04338jfdaynr1xhn9xsrkjm9j-haskell-gi-0.21.0/lib/ghc-8.4.1/x86_64-linux-ghc-8.4.1
Private executables installed in:
/nix/store/xm5l1bg04338jfdaynr1xhn9xsrkjm9j-haskell-gi-0.21.0/libexec/x86_64-linux-ghc-8.4.1/haskell-gi-0.21.0
Data files installed in:
/nix/store/xm5l1bg04338jfdaynr1xhn9xsrkjm9j-haskell-gi-0.21.0/share/x86_64-linux-ghc-8.4.1/haskell-gi-0.21.0
Documentation installed in:
/nix/store/w30230wwi57dzpfpbfplaa0r649k593f-haskell-gi-0.21.0-doc/share/doc
Configuration files installed in:
/nix/store/xm5l1bg04338jfdaynr1xhn9xsrkjm9j-haskell-gi-0.21.0/etc
No alex found
Using ar found on system at:
/nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/ar
No c2hs found
No cpphs found
Using doctest version 0.15.0 found on system at:
/nix/store/ic6s9wsjv9zgs3hz1ijlfwk02h0gfn5m-doctest-0.15.0/bin/doctest
Using gcc version 7.3.0 given by user at:
/nix/store/4r5kszyy0iirc5agfah45lvz7mnnsrb4-gcc-wrapper-7.3.0/bin/gcc
Using ghc version 8.4.1 found on system at:
/nix/store/8cdbwmwrlx4hxnpvil2ddmnk7y2bki4s-ghc-8.4.1/bin/ghc
Using ghc-pkg version 8.4.1 found on system at:
/nix/store/8cdbwmwrlx4hxnpvil2ddmnk7y2bki4s-ghc-8.4.1/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.19.0 found on system at:
/nix/store/8cdbwmwrlx4hxnpvil2ddmnk7y2bki4s-ghc-8.4.1/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/8cdbwmwrlx4hxnpvil2ddmnk7y2bki4s-ghc-8.4.1/bin/hpc
Using hsc2hs version 0.68.3 found on system at:
/nix/store/8cdbwmwrlx4hxnpvil2ddmnk7y2bki4s-ghc-8.4.1/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/p6qm3s4h4nx2x7f5ghbpih28gs6cr87m-hscolour-1.24.4/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/1is4c0vfcs0q5i3ygij21y6z713lihw9-binutils-wrapper-2.28.1/bin/ld
No lhc found
No lhc-pkg found
Using pkg-config version 0.29.2 found on system at:
/nix/store/378vwwffwdp4pir08mfd6iz3nmj4zf7w-pkg-config-0.29.2/bin/pkg-config
Using runghc version 8.4.1 found on system at:
/nix/store/8cdbwmwrlx4hxnpvil2ddmnk7y2bki4s-ghc-8.4.1/bin/runghc
Using strip version 2.28 found on system at:
/nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
Using tar found on system at:
/nix/store/rng0r3whml1jql1s6ps11v7f8cxmna04-gnutar-1.30/bin/tar
No uhc found
building
Preprocessing test suite 'doctests' for haskell-gi-0.21.0..
Building test suite 'doctests' for haskell-gi-0.21.0..
[1 of 1] Compiling Main             ( DocTests.hs, dist/build/doctests/doctests-tmp/Main.o )
Linking dist/build/doctests/doctests ...
Preprocessing library for haskell-gi-0.21.0..
Building library for haskell-gi-0.21.0..
[ 1 of 58] Compiling Data.GI.CodeGen.GType ( dist/build/Data/GI/CodeGen/GType.hs, dist/build/Data/GI/CodeGen/GType.o )
[ 2 of 58] Compiling Data.GI.CodeGen.GtkDoc ( lib/Data/GI/CodeGen/GtkDoc.hs, dist/build/Data/GI/CodeGen/GtkDoc.o )
[ 3 of 58] Compiling Data.GI.CodeGen.PkgConfig ( lib/Data/GI/CodeGen/PkgConfig.hs, dist/build/Data/GI/CodeGen/PkgConfig.o )
[ 4 of 58] Compiling Data.GI.CodeGen.ProjectInfo ( lib/Data/GI/CodeGen/ProjectInfo.hs, dist/build/Data/GI/CodeGen/ProjectInfo.o )
[ 5 of 58] Compiling Data.GI.CodeGen.Util ( lib/Data/GI/CodeGen/Util.hs, dist/build/Data/GI/CodeGen/Util.o )
[ 6 of 58] Compiling Data.GI.CodeGen.ModulePath ( lib/Data/GI/CodeGen/ModulePath.hs, dist/build/Data/GI/CodeGen/ModulePath.o )
[ 7 of 58] Compiling Data.GI.CodeGen.LibGIRepository ( lib/Data/GI/CodeGen/LibGIRepository.hs, dist/build/Data/GI/CodeGen/LibGIRepository.o )
[ 8 of 58] Compiling Data.GI.GIR.Allocation ( lib/Data/GI/GIR/Allocation.hs, dist/build/Data/GI/GIR/Allocation.o )
[ 9 of 58] Compiling Data.GI.GIR.BasicTypes ( lib/Data/GI/GIR/BasicTypes.hs, dist/build/Data/GI/GIR/BasicTypes.o )
[10 of 58] Compiling Data.GI.CodeGen.Type ( lib/Data/GI/CodeGen/Type.hs, dist/build/Data/GI/CodeGen/Type.o )
[11 of 58] Compiling Data.GI.GIR.Repository ( lib/Data/GI/GIR/Repository.hs, dist/build/Data/GI/GIR/Repository.o )
[12 of 58] Compiling Data.GI.GIR.XMLUtils ( lib/Data/GI/GIR/XMLUtils.hs, dist/build/Data/GI/GIR/XMLUtils.o )
[13 of 58] Compiling Data.GI.GIR.Documentation ( lib/Data/GI/GIR/Documentation.hs, dist/build/Data/GI/GIR/Documentation.o )
[14 of 58] Compiling Data.GI.GIR.Deprecation ( lib/Data/GI/GIR/Deprecation.hs, dist/build/Data/GI/GIR/Deprecation.o )
[15 of 58] Compiling Data.GI.GIR.Parser ( lib/Data/GI/GIR/Parser.hs, dist/build/Data/GI/GIR/Parser.o )
[16 of 58] Compiling Data.GI.GIR.Type ( lib/Data/GI/GIR/Type.hs, dist/build/Data/GI/GIR/Type.o )
[17 of 58] Compiling Data.GI.GIR.Enum ( lib/Data/GI/GIR/Enum.hs, dist/build/Data/GI/GIR/Enum.o )
[18 of 58] Compiling Data.GI.GIR.Flags ( lib/Data/GI/GIR/Flags.hs, dist/build/Data/GI/GIR/Flags.o )
[19 of 58] Compiling Data.GI.GIR.Constant ( lib/Data/GI/GIR/Constant.hs, dist/build/Data/GI/GIR/Constant.o )
[20 of 58] Compiling Data.GI.GIR.Arg  ( lib/Data/GI/GIR/Arg.hs, dist/build/Data/GI/GIR/Arg.o )
[21 of 58] Compiling Data.GI.GIR.Property ( lib/Data/GI/GIR/Property.hs, dist/build/Data/GI/GIR/Property.o )
[22 of 58] Compiling Data.GI.GIR.Callable ( lib/Data/GI/GIR/Callable.hs, dist/build/Data/GI/GIR/Callable.o )
[23 of 58] Compiling Data.GI.GIR.Signal ( lib/Data/GI/GIR/Signal.hs, dist/build/Data/GI/GIR/Signal.o )
[24 of 58] Compiling Data.GI.GIR.Method ( lib/Data/GI/GIR/Method.hs, dist/build/Data/GI/GIR/Method.o )
[25 of 58] Compiling Data.GI.GIR.Object ( lib/Data/GI/GIR/Object.hs, dist/build/Data/GI/GIR/Object.o )
[26 of 58] Compiling Data.GI.GIR.Interface ( lib/Data/GI/GIR/Interface.hs, dist/build/Data/GI/GIR/Interface.o )
[27 of 58] Compiling Data.GI.GIR.Function ( lib/Data/GI/GIR/Function.hs, dist/build/Data/GI/GIR/Function.o )
[28 of 58] Compiling Data.GI.GIR.Callback ( lib/Data/GI/GIR/Callback.hs, dist/build/Data/GI/GIR/Callback.o )
[29 of 58] Compiling Data.GI.GIR.Field ( lib/Data/GI/GIR/Field.hs, dist/build/Data/GI/GIR/Field.o )
[30 of 58] Compiling Data.GI.GIR.Union ( lib/Data/GI/GIR/Union.hs, dist/build/Data/GI/GIR/Union.o )
[31 of 58] Compiling Data.GI.GIR.Struct ( lib/Data/GI/GIR/Struct.hs, dist/build/Data/GI/GIR/Struct.o )
[32 of 58] Compiling Data.GI.GIR.Alias ( lib/Data/GI/GIR/Alias.hs, dist/build/Data/GI/GIR/Alias.o )
[33 of 58] Compiling Data.GI.CodeGen.API ( lib/Data/GI/CodeGen/API.hs, dist/build/Data/GI/CodeGen/API.o )
[34 of 58] Compiling Data.GI.CodeGen.Overrides ( lib/Data/GI/CodeGen/Overrides.hs, dist/build/Data/GI/CodeGen/Overrides.o )
[35 of 58] Compiling Data.GI.CodeGen.Config ( lib/Data/GI/CodeGen/Config.hs, dist/build/Data/GI/CodeGen/Config.o )
[36 of 58] Compiling Data.GI.CodeGen.Fixups ( lib/Data/GI/CodeGen/Fixups.hs, dist/build/Data/GI/CodeGen/Fixups.o )
[37 of 58] Compiling Data.GI.CodeGen.CtoHaskellMap[boot] ( lib/Data/GI/CodeGen/CtoHaskellMap.hs-boot, dist/build/Data/GI/CodeGen/CtoHaskellMap.o-boot )
[38 of 58] Compiling Data.GI.CodeGen.Code ( lib/Data/GI/CodeGen/Code.hs, dist/build/Data/GI/CodeGen/Code.o )
[39 of 58] Compiling Data.GI.CodeGen.SymbolNaming ( lib/Data/GI/CodeGen/SymbolNaming.hs, dist/build/Data/GI/CodeGen/SymbolNaming.o )
[40 of 58] Compiling Data.GI.CodeGen.CtoHaskellMap ( lib/Data/GI/CodeGen/CtoHaskellMap.hs, dist/build/Data/GI/CodeGen/CtoHaskellMap.o )
[41 of 58] Compiling Data.GI.CodeGen.OverloadedLabels ( lib/Data/GI/CodeGen/OverloadedLabels.hs, dist/build/Data/GI/CodeGen/OverloadedLabels.o )
[42 of 58] Compiling Data.GI.CodeGen.Inheritance ( lib/Data/GI/CodeGen/Inheritance.hs, dist/build/Data/GI/CodeGen/Inheritance.o )
[43 of 58] Compiling Data.GI.CodeGen.Haddock ( lib/Data/GI/CodeGen/Haddock.hs, dist/build/Data/GI/CodeGen/Haddock.o )
[44 of 58] Compiling Data.GI.CodeGen.GObject ( lib/Data/GI/CodeGen/GObject.hs, dist/build/Data/GI/CodeGen/GObject.o )
[45 of 58] Compiling Data.GI.CodeGen.EnumFlags ( lib/Data/GI/CodeGen/EnumFlags.hs, dist/build/Data/GI/CodeGen/EnumFlags.o )
[46 of 58] Compiling Data.GI.CodeGen.Conversions ( lib/Data/GI/CodeGen/Conversions.hs, dist/build/Data/GI/CodeGen/Conversions.o )
[47 of 58] Compiling Data.GI.CodeGen.Transfer ( lib/Data/GI/CodeGen/Transfer.hs, dist/build/Data/GI/CodeGen/Transfer.o )
[48 of 58] Compiling Data.GI.CodeGen.Struct ( lib/Data/GI/CodeGen/Struct.hs, dist/build/Data/GI/CodeGen/Struct.o )
[49 of 58] Compiling Data.GI.CodeGen.Properties ( lib/Data/GI/CodeGen/Properties.hs, dist/build/Data/GI/CodeGen/Properties.o )
[50 of 58] Compiling Data.GI.CodeGen.Constant ( lib/Data/GI/CodeGen/Constant.hs, dist/build/Data/GI/CodeGen/Constant.o )
[51 of 58] Compiling Data.GI.CodeGen.Callable ( lib/Data/GI/CodeGen/Callable.hs, dist/build/Data/GI/CodeGen/Callable.o )
[52 of 58] Compiling Data.GI.CodeGen.Signal ( lib/Data/GI/CodeGen/Signal.hs, dist/build/Data/GI/CodeGen/Signal.o )
[53 of 58] Compiling Data.GI.CodeGen.OverloadedSignals ( lib/Data/GI/CodeGen/OverloadedSignals.hs, dist/build/Data/GI/CodeGen/OverloadedSignals.o )
[54 of 58] Compiling Data.GI.CodeGen.OverloadedMethods ( lib/Data/GI/CodeGen/OverloadedMethods.hs, dist/build/Data/GI/CodeGen/OverloadedMethods.o )
[55 of 58] Compiling Data.GI.CodeGen.CodeGen ( lib/Data/GI/CodeGen/CodeGen.hs, dist/build/Data/GI/CodeGen/CodeGen.o )
[56 of 58] Compiling Data.GI.CodeGen.CabalHooks ( lib/Data/GI/CodeGen/CabalHooks.hs, dist/build/Data/GI/CodeGen/CabalHooks.o )
[57 of 58] Compiling Paths_haskell_gi ( dist/build/autogen/Paths_haskell_gi.hs, dist/build/Paths_haskell_gi.o )
[58 of 58] Compiling Data.GI.CodeGen.Cabal ( lib/Data/GI/CodeGen/Cabal.hs, dist/build/Data/GI/CodeGen/Cabal.o )
[ 1 of 58] Compiling Data.GI.CodeGen.GType ( dist/build/Data/GI/CodeGen/GType.hs, dist/build/Data/GI/CodeGen/GType.p_o )
[ 2 of 58] Compiling Data.GI.CodeGen.GtkDoc ( lib/Data/GI/CodeGen/GtkDoc.hs, dist/build/Data/GI/CodeGen/GtkDoc.p_o )
[ 3 of 58] Compiling Data.GI.CodeGen.PkgConfig ( lib/Data/GI/CodeGen/PkgConfig.hs, dist/build/Data/GI/CodeGen/PkgConfig.p_o )
[ 4 of 58] Compiling Data.GI.CodeGen.ProjectInfo ( lib/Data/GI/CodeGen/ProjectInfo.hs, dist/build/Data/GI/CodeGen/ProjectInfo.p_o )
[ 5 of 58] Compiling Data.GI.CodeGen.Util ( lib/Data/GI/CodeGen/Util.hs, dist/build/Data/GI/CodeGen/Util.p_o )
[ 6 of 58] Compiling Data.GI.CodeGen.ModulePath ( lib/Data/GI/CodeGen/ModulePath.hs, dist/build/Data/GI/CodeGen/ModulePath.p_o )
[ 7 of 58] Compiling Data.GI.CodeGen.LibGIRepository ( lib/Data/GI/CodeGen/LibGIRepository.hs, dist/build/Data/GI/CodeGen/LibGIRepository.p_o )
[ 8 of 58] Compiling Data.GI.GIR.Allocation ( lib/Data/GI/GIR/Allocation.hs, dist/build/Data/GI/GIR/Allocation.p_o )
[ 9 of 58] Compiling Data.GI.GIR.BasicTypes ( lib/Data/GI/GIR/BasicTypes.hs, dist/build/Data/GI/GIR/BasicTypes.p_o )
[10 of 58] Compiling Data.GI.CodeGen.Type ( lib/Data/GI/CodeGen/Type.hs, dist/build/Data/GI/CodeGen/Type.p_o )
[11 of 58] Compiling Data.GI.GIR.Repository ( lib/Data/GI/GIR/Repository.hs, dist/build/Data/GI/GIR/Repository.p_o )
[12 of 58] Compiling Data.GI.GIR.XMLUtils ( lib/Data/GI/GIR/XMLUtils.hs, dist/build/Data/GI/GIR/XMLUtils.p_o )
[13 of 58] Compiling Data.GI.GIR.Documentation ( lib/Data/GI/GIR/Documentation.hs, dist/build/Data/GI/GIR/Documentation.p_o )
[14 of 58] Compiling Data.GI.GIR.Deprecation ( lib/Data/GI/GIR/Deprecation.hs, dist/build/Data/GI/GIR/Deprecation.p_o )
[15 of 58] Compiling Data.GI.GIR.Parser ( lib/Data/GI/GIR/Parser.hs, dist/build/Data/GI/GIR/Parser.p_o )
[16 of 58] Compiling Data.GI.GIR.Type ( lib/Data/GI/GIR/Type.hs, dist/build/Data/GI/GIR/Type.p_o )
[17 of 58] Compiling Data.GI.GIR.Enum ( lib/Data/GI/GIR/Enum.hs, dist/build/Data/GI/GIR/Enum.p_o )
[18 of 58] Compiling Data.GI.GIR.Flags ( lib/Data/GI/GIR/Flags.hs, dist/build/Data/GI/GIR/Flags.p_o )
[19 of 58] Compiling Data.GI.GIR.Constant ( lib/Data/GI/GIR/Constant.hs, dist/build/Data/GI/GIR/Constant.p_o )
[20 of 58] Compiling Data.GI.GIR.Arg  ( lib/Data/GI/GIR/Arg.hs, dist/build/Data/GI/GIR/Arg.p_o )
[21 of 58] Compiling Data.GI.GIR.Property ( lib/Data/GI/GIR/Property.hs, dist/build/Data/GI/GIR/Property.p_o )
[22 of 58] Compiling Data.GI.GIR.Callable ( lib/Data/GI/GIR/Callable.hs, dist/build/Data/GI/GIR/Callable.p_o )
[23 of 58] Compiling Data.GI.GIR.Signal ( lib/Data/GI/GIR/Signal.hs, dist/build/Data/GI/GIR/Signal.p_o )
[24 of 58] Compiling Data.GI.GIR.Method ( lib/Data/GI/GIR/Method.hs, dist/build/Data/GI/GIR/Method.p_o )
[25 of 58] Compiling Data.GI.GIR.Object ( lib/Data/GI/GIR/Object.hs, dist/build/Data/GI/GIR/Object.p_o )
[26 of 58] Compiling Data.GI.GIR.Interface ( lib/Data/GI/GIR/Interface.hs, dist/build/Data/GI/GIR/Interface.p_o )
[27 of 58] Compiling Data.GI.GIR.Function ( lib/Data/GI/GIR/Function.hs, dist/build/Data/GI/GIR/Function.p_o )
[28 of 58] Compiling Data.GI.GIR.Callback ( lib/Data/GI/GIR/Callback.hs, dist/build/Data/GI/GIR/Callback.p_o )
[29 of 58] Compiling Data.GI.GIR.Field ( lib/Data/GI/GIR/Field.hs, dist/build/Data/GI/GIR/Field.p_o )
[30 of 58] Compiling Data.GI.GIR.Union ( lib/Data/GI/GIR/Union.hs, dist/build/Data/GI/GIR/Union.p_o )
[31 of 58] Compiling Data.GI.GIR.Struct ( lib/Data/GI/GIR/Struct.hs, dist/build/Data/GI/GIR/Struct.p_o )
[32 of 58] Compiling Data.GI.GIR.Alias ( lib/Data/GI/GIR/Alias.hs, dist/build/Data/GI/GIR/Alias.p_o )
[33 of 58] Compiling Data.GI.CodeGen.API ( lib/Data/GI/CodeGen/API.hs, dist/build/Data/GI/CodeGen/API.p_o )
[34 of 58] Compiling Data.GI.CodeGen.Overrides ( lib/Data/GI/CodeGen/Overrides.hs, dist/build/Data/GI/CodeGen/Overrides.p_o )
[35 of 58] Compiling Data.GI.CodeGen.Config ( lib/Data/GI/CodeGen/Config.hs, dist/build/Data/GI/CodeGen/Config.p_o )
[36 of 58] Compiling Data.GI.CodeGen.Fixups ( lib/Data/GI/CodeGen/Fixups.hs, dist/build/Data/GI/CodeGen/Fixups.p_o )
[37 of 58] Compiling Data.GI.CodeGen.CtoHaskellMap[boot] ( lib/Data/GI/CodeGen/CtoHaskellMap.hs-boot, dist/build/Data/GI/CodeGen/CtoHaskellMap.p_o-boot )
[38 of 58] Compiling Data.GI.CodeGen.Code ( lib/Data/GI/CodeGen/Code.hs, dist/build/Data/GI/CodeGen/Code.p_o )
[39 of 58] Compiling Data.GI.CodeGen.SymbolNaming ( lib/Data/GI/CodeGen/SymbolNaming.hs, dist/build/Data/GI/CodeGen/SymbolNaming.p_o )
[40 of 58] Compiling Data.GI.CodeGen.CtoHaskellMap ( lib/Data/GI/CodeGen/CtoHaskellMap.hs, dist/build/Data/GI/CodeGen/CtoHaskellMap.p_o )
[41 of 58] Compiling Data.GI.CodeGen.OverloadedLabels ( lib/Data/GI/CodeGen/OverloadedLabels.hs, dist/build/Data/GI/CodeGen/OverloadedLabels.p_o )
[42 of 58] Compiling Data.GI.CodeGen.Inheritance ( lib/Data/GI/CodeGen/Inheritance.hs, dist/build/Data/GI/CodeGen/Inheritance.p_o )
[43 of 58] Compiling Data.GI.CodeGen.Haddock ( lib/Data/GI/CodeGen/Haddock.hs, dist/build/Data/GI/CodeGen/Haddock.p_o )
[44 of 58] Compiling Data.GI.CodeGen.GObject ( lib/Data/GI/CodeGen/GObject.hs, dist/build/Data/GI/CodeGen/GObject.p_o )
[45 of 58] Compiling Data.GI.CodeGen.EnumFlags ( lib/Data/GI/CodeGen/EnumFlags.hs, dist/build/Data/GI/CodeGen/EnumFlags.p_o )
[46 of 58] Compiling Data.GI.CodeGen.Conversions ( lib/Data/GI/CodeGen/Conversions.hs, dist/build/Data/GI/CodeGen/Conversions.p_o )
[47 of 58] Compiling Data.GI.CodeGen.Transfer ( lib/Data/GI/CodeGen/Transfer.hs, dist/build/Data/GI/CodeGen/Transfer.p_o )
[48 of 58] Compiling Data.GI.CodeGen.Struct ( lib/Data/GI/CodeGen/Struct.hs, dist/build/Data/GI/CodeGen/Struct.p_o )
[49 of 58] Compiling Data.GI.CodeGen.Properties ( lib/Data/GI/CodeGen/Properties.hs, dist/build/Data/GI/CodeGen/Properties.p_o )
[50 of 58] Compiling Data.GI.CodeGen.Constant ( lib/Data/GI/CodeGen/Constant.hs, dist/build/Data/GI/CodeGen/Constant.p_o )
[51 of 58] Compiling Data.GI.CodeGen.Callable ( lib/Data/GI/CodeGen/Callable.hs, dist/build/Data/GI/CodeGen/Callable.p_o )
[52 of 58] Compiling Data.GI.CodeGen.Signal ( lib/Data/GI/CodeGen/Signal.hs, dist/build/Data/GI/CodeGen/Signal.p_o )
[53 of 58] Compiling Data.GI.CodeGen.OverloadedSignals ( lib/Data/GI/CodeGen/OverloadedSignals.hs, dist/build/Data/GI/CodeGen/OverloadedSignals.p_o )
[54 of 58] Compiling Data.GI.CodeGen.OverloadedMethods ( lib/Data/GI/CodeGen/OverloadedMethods.hs, dist/build/Data/GI/CodeGen/OverloadedMethods.p_o )
[55 of 58] Compiling Data.GI.CodeGen.CodeGen ( lib/Data/GI/CodeGen/CodeGen.hs, dist/build/Data/GI/CodeGen/CodeGen.p_o )
[56 of 58] Compiling Data.GI.CodeGen.CabalHooks ( lib/Data/GI/CodeGen/CabalHooks.hs, dist/build/Data/GI/CodeGen/CabalHooks.p_o )
[57 of 58] Compiling Paths_haskell_gi ( dist/build/autogen/Paths_haskell_gi.hs, dist/build/Paths_haskell_gi.p_o )
[58 of 58] Compiling Data.GI.CodeGen.Cabal ( lib/Data/GI/CodeGen/Cabal.hs, dist/build/Data/GI/CodeGen/Cabal.p_o )
Preprocessing executable 'haskell-gi' for haskell-gi-0.21.0..
Building executable 'haskell-gi' for haskell-gi-0.21.0..
[1 of 1] Compiling Main             ( cmdline/haskell-gi.hs, dist/build/haskell-gi/haskell-gi-tmp/Main.o )
Linking dist/build/haskell-gi/haskell-gi ...
running tests
Running 1 test suites...
Test suite doctests: RUNNING...
<command line>: user specified .o/.so/.DLL could not be loaded (libgirepository-1.0.so: cannot open shared object file: No such file or directory)
Whilst trying to load:  (dynamic) girepository-1.0
Additional directories searched: (none)
doctests: fd:15: hGetLine: end of file
Test suite doctests: FAIL
Test suite logged to: dist/test/haskell-gi-0.21.0-doctests.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for ‘/nix/store/kwsj7b80mx91fy6ssgfxq3acxascddgf-haskell-gi-0.21.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/i2hs8sd7mis8bj6cwgyqlkkmnka87ylx-ghc-8.4.1-with-packages.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/i2hs8sd7mis8bj6cwgyqlkkmnka87ylx-ghc-8.4.1-with-packages.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.78, NixOS, 17.09.2875.c2b668ee726 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2875.c2b668ee726"`
 - channels(illabout): `"unstable-18.03pre130932.cc4677c36ee"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37724
