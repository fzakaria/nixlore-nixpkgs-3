From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gi-gdkx11: restrict to versions below 4
Date: Sun, 09 Feb 2020 01:42:46 +0000
Message-ID: <79525.c583795101@nixpkgs.nixlore.dev>
In-Reply-To: <79525@nixpkgs.nixlore.dev>
References: <79525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79525#issuecomment-583795101
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this will work to get `gi-gdkx11` compiling as-is.

I've tried to compile `gi-gdkx11-3.0.9` with the following command, but I get an error:

```console
$ nix-build -E 'with import ./. {}; haskellPackages.callHackage "gi-gdkx11" "3.0.9" {}'
...
configuring
configureFlags: --verbose --prefix=/nix/store/cbvnd84y7f5bsyxsajz2wy4f8zp7zkdv-gi-gdkx11-3.0.9 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/asz1zd328cldf27i3vzwisdyxbjpf3yz-gi-gdkx11-3.0.9-doc/share/doc/gi-gdkx11-3.0.9 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j4 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/w4p00d7v2mzcapzv1miryamg2sq19bwj-ncurses-6.1-20190112/lib --extra-lib-dirs=/nix/store/pfws5vmlr6m8qghz3v7pm8zf1x607gp4-libffi-3.3/lib --extra-lib-dirs=/nix/store/qqyagbb106qfx7f45bwxzmcvxpmvfggp-gmp-6.1.2/lib --extra-include-dirs=/nix/store/wdn8mff6k211j5mk33wavqfxsxxvsrkd-gobject-introspection-1.62.0-dev/include --extra-lib-dirs=/nix/store/wdn8mff6k211j5mk33wavqfxsxxvsrkd-gobject-introspection-1.62.0-dev/lib --extra-include-dirs=/nix/store/b5v42mnrj3nvvrmm26vwkw73fwk1c3n0-libffi-3.3-dev/include --extra-lib-dirs=/nix/store/b5v42mnrj3nvvrmm26vwkw73fwk1c3n0-libffi-3.3-dev/lib --extra-lib-dirs=/nix/store/pfws5vmlr6m8qghz3v7pm8zf1x607gp4-libffi-3.3/lib --extra-include-dirs=/nix/store/2l3lj1v8skfy6z86nvdac5anh6j1ppz2-glib-2.62.4-dev/include --extra-lib-dirs=/nix/store/2l3lj1v8skfy6z86nvdac5anh6j1ppz2-glib-2.62.4-dev/lib --extra-include-dirs=/nix/store/zwlzd0c6adm3v2az2dr13r3i4zjq2vwb-zlib-1.2.11-dev/include --extra-lib-dirs=/nix/store/zwlzd0c6adm3v2az2dr13r3i4zjq2vwb-zlib-1.2.11-dev/lib --extra-lib-dirs=/nix/store/vz8xrrnnr0r9mglwqzjk25d71vdlryag-zlib-1.2.11/lib --extra-include-dirs=/nix/store/azcydh7bnsj131wzydzgf0p7nh2590cz-gettext-0.20.1/include --extra-lib-dirs=/nix/store/azcydh7bnsj131wzydzgf0p7nh2590cz-gettext-0.20.1/lib --extra-include-dirs=/nix/store/gxbr1jc725v6j8acq7aavymdml9dimh8-glibc-iconv-2.27/include --extra-lib-dirs=/nix/store/ijxlhkf9j7dppqr3vlgwwyyanqzz7977-glib-2.62.4/lib --extra-lib-dirs=/nix/store/l1anxs2364a2l4c0pfm17pj25h8bx99n-gobject-introspection-1.62.0/lib
Using Parsec parser
Did not find a GI repository for GdkX11-3.0 in ["/nix/store/wdn8mff6k211j5mk33wavqfxsxxvsrkd-gobject-introspection-1.62.0-dev/share/gir-1.0","/nix/store/wdn8mff6k211j5mk33wavqfxsxxvsrkd-gobject-introspection-1.62.0-dev/share/gir-1.0","/nix/store/wdn8mff6k211j5mk33wavqfxsxxvsrkd-gobject-introspection-1.62.0-dev/share/gir-1.0","/nix/store/wdn8mff6k211j5mk33wavqfxsxxvsrkd-gobject-introspection-1.62.0-dev/share/gir-1.0","/nix/store/wdn8mff6k211j5mk33wavqfxsxxvsrkd-gobject-introspection-1.62.0-dev/share/gir-1.0"].
CallStack (from HasCallStack):
  error, called at lib/Data/GI/GIR/Repository.hs:89:20 in haskell-gi-0.23.0-7CoJoCKfEerKdqQHmXLNkT:Data.GI.GIR.Repository
...
```

The error in question is:

```
Did not find a GI repository for GdkX11-3.0 in ["/nix/store/wdn8mff6k211j5mk33wavqfxsxxvsrkd-gobject-introspection-1.62.0-dev/share/gir-1.0","/nix/store/wdn8mff6k211j5mk33wavqfxsxxvsrkd-gobject-introspection-1.62.0-dev/share/gir-1.0","/nix/store/wdn8mff6k211j5mk33wavqfxsxxvsrkd-gobject-introspection-1.62.0-dev/share/gir-1.0","/nix/store/wdn8mff6k211j5mk33wavqfxsxxvsrkd-gobject-introspection-1.62.0-dev/share/gir-1.0","/nix/store/wdn8mff6k211j5mk33wavqfxsxxvsrkd-gobject-introspection-1.62.0-dev/share/gir-1.0"].
```

`gi-gdkx11` might need some overrides to get building correctly.
