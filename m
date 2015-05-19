From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellng: Cannot enter a build environment for GTK3
Date: Tue, 19 May 2015 13:42:34 +0000
Message-ID: <7904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7904
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ollie@nixos ~> cd ~/work/gtk2hs/gtk
ollie@nixos ~/w/g/gtk> cat shell.nix
with (import <nixpkgs> {}).pkgs;
let pkg = haskellngPackages.callPackage
            ({ mkDerivation, array, base, bytestring, cairo, containers, gio
             , glib, gtk2hs-buildtools, gtk3, mtl, pango, stdenv, text, time
             , transformers
             }:
             mkDerivation {
               pname = "gtk3";
               version = "0.13.6";
               src = ./.;
               isLibrary = true;
               isExecutable = true;
               buildDepends = [
                 array base bytestring cairo containers gio glib mtl pango text time
                 transformers
               ];
               buildTools = [ gtk2hs-buildtools ];
               pkgconfigDepends = [ gtk3 ];
               homepage = "http://projects.haskell.org/gtk2hs/";
               description = "Binding to the Gtk+ graphical user interface library";
               license = stdenv.lib.licenses.lgpl21;
             }) { gtk3 = null; };
in
  pkg.env
ollie@nixos ~/w/g/gtk> nix-shell -I ~

[nix-shell:~/work/gtk2hs/gtk]$ cabal configure
Warning: The package list for 'hackage.haskell.org' is 123.6 days old.
Run 'cabal update' to get the latest list of available packages.
Resolving dependencies...
Configuring gtk3-0.13.6...
setup: The pkg-config package 'gthread-2.0' is required but it could not be
found.
```
Oddly, if I try and use `pkg` rather than `pkg.env` in `shell.nix`, `nix-build` can see `gthread`, but is still unable to build `gtk3`:
```
ollie@nixos ~/w/g/gtk> nix-build -I ~ shell.nix
these derivations will be built:
  /nix/store/xxsz7zd20gsfgq954pwq87q3ifqzz4kg-haskell-gtk3-0.13.6.drv
building path(s) ‘/nix/store/9zqva67nik375l8kxs313355q8gbfqdf-haskell-gtk3-0.13.6’
setupCompilerEnvironmentPhase
Build with /nix/store/cgddwzz9hkdgprvbymphv8yprc66zxk7-ghc-7.10.1.
unpacking sources
unpacking source archive /nix/store/vkdx9jsvyb7b8329rkza0gi4wzmxh1kp-gtk
source root is gtk
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-haskell-gtk3-0.13.6.drv-0/package.conf.d -j8 -threaded
[1 of 2] Compiling SetupWrapper     ( SetupWrapper.hs, /tmp/nix-build-haskell-gtk3-0.13.6.drv-0/SetupWrapper.o )
[2 of 2] Compiling Main             ( Setup.hs, /tmp/nix-build-haskell-gtk3-0.13.6.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/9zqva67nik375l8kxs313355q8gbfqdf-haskell-gtk3-0.13.6 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-haskell-gtk3-0.13.6.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/9zqva67nik375l8kxs313355q8gbfqdf-haskell-gtk3-0.13.6/lib/ghc-7.10.1/gtk3-0.13.6 --ghc-option=-j8 --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests --extra-include-dirs=/nix/store/gzc6lpi4v9iwj3z5jznrwnmj77ws8p9j-glib-2.44.0/include --extra-lib-dirs=/nix/store/gzc6lpi4v9iwj3z5jznrwnmj77ws8p9j-glib-2.44.0/lib --extra-include-dirs=/nix/store/zx0hnalq0sqg98wc1w2g4wjc553sy2ba-pcre-8.37/include --extra-lib-dirs=/nix/store/zx0hnalq0sqg98wc1w2g4wjc553sy2ba-pcre-8.37/lib --extra-include-dirs=/nix/store/qgkv4wcgsjiqq0049r6cz1fk9mw6265n-zlib-1.2.8/include --extra-lib-dirs=/nix/store/qgkv4wcgsjiqq0049r6cz1fk9mw6265n-zlib-1.2.8/lib --extra-include-dirs=/nix/store/z028fvj3k1gpgvm92x33i34v1yjf5id4-libffi-3.2.1/include --extra-lib-dirs=/nix/store/z028fvj3k1gpgvm92x33i34v1yjf5id4-libffi-3.2.1/lib --extra-include-dirs=/nix/store/c2zjp7bqmp5wvpkrpl7p7sfhxbdyfryy-glibc-2.21/include --extra-lib-dirs=/nix/store/c2zjp7bqmp5wvpkrpl7p7sfhxbdyfryy-glibc-2.21/lib
Configuring gtk3-0.13.6...
Flags chosen: fmode-binary=True, build-demos=False, have-gio=True
Dependency array -any: using array-0.5.1.0
Dependency base ==4.*: using base-4.8.0.0
Dependency bytestring -any: using bytestring-0.10.6.0
Dependency cairo >=0.13.0.0 && <0.14: using cairo-0.13.1.0
Dependency containers -any: using containers-0.5.6.2
Dependency gio >=0.13.0 && <0.14: using gio-0.13.1.0
Dependency glib >=0.13.0.0 && <0.14: using glib-0.13.1.0
Dependency gtk3 ==0.13.6: using gtk3-0.13.6
Dependency mtl -any: using mtl-2.2.1
Dependency pango >=0.13.0.0 && <0.14: using pango-0.13.1.0
Dependency text >=0.11.0.6 && <1.3: using text-1.2.0.4
Dependency time -any: using time-1.5.0.1
Dependency transformers -any: using transformers-0.4.2.0
Dependency gthread-2.0 -any: using version 2.44.0
setup: The pkg-config package 'gtk+-3.0' is required but it could not be
found.
builder for ‘/nix/store/xxsz7zd20gsfgq954pwq87q3ifqzz4kg-haskell-gtk3-0.13.6.drv’ failed with exit code 1
error: build of ‘/nix/store/xxsz7zd20gsfgq954pwq87q3ifqzz4kg-haskell-gtk3-0.13.6.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7904
