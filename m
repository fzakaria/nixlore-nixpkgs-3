From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fix gi vte haskell pkg
Date: Tue, 07 Aug 2018 00:43:08 +0000
Message-ID: <44529.rc208068749@nixpkgs.nixlore.dev>
In-Reply-To: <44529.rc207938512@nixpkgs.nixlore.dev>
References: <44529@nixpkgs.nixlore.dev> <44529.rc207938512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44529#discussion_r208068749
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -150,6 +150,7 @@ self: super: builtins.intersectAttrs super {
>  
>    # Add necessary reference to gtk3 package
>    gi-dbusmenugtk3 = addPkgconfigDepend super.gi-dbusmenugtk3 pkgs.gtk3;
> +  gi-vte = addPkgconfigDepend (super.gi-vte.override { vte = pkgs.gnome3.vte; }) pkgs.gnome3.gtk;

@peti thanks for taking another look at this.

If all I do is the inner override of the version of `vte` (and not the outter `addPkgconfigDepend` of `gtk`) then `gi-vte` gets an error while building:

```sh
$ NIX_PATH=".." nix-shell -p "haskellPackages.ghcWithPackages (pkgs: [pkgs.gi-vte])"
these derivations will be built:
  /nix/store/637qv7q7qxpx8l3abx1xbkpk799sg8j7-gi-vte-2.91.17.drv
  /nix/store/anvs1065djl8f5r60vzbzmy3hgbyhymh-ghc-8.4.3-with-packages.drv
building '/nix/store/637qv7q7qxpx8l3abx1xbkpk799sg8j7-gi-vte-2.91.17.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/yc8an71h8cah8w6fw0xykjxl68a8j1h7-ghc-8.4.3.
ignoring (possibly broken) abi-depends field for packages
ignoring (possibly broken) abi-depends field for packages
unpacking sources
unpacking source archive /nix/store/hhikx5nciaprryaym4c47ckydzcvd5m5-gi-vte-2.91.17.tar.gz
source root is gi-vte-2.91.17
setting SOURCE_DATE_EPOCH to timestamp 1515607667 of file gi-vte-2.91.17/Vte.overrides
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-gi-vte-2.91.17.drv-0/setup-package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-gi-vte-2.91.17.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/pxwjhxi161hjksgygfqks0z2qr7xava7-gi-vte-2.91.17 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-gi-vte-2.91.17.drv-0/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=all-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/3cnh0n698w18l5g933wrx22zvkhcj8ik-ncurses-6.1/lib --extra-lib-dirs=/nix/store/bi9nx8f8kl8apgd544hkx2dsvlvr4zix-gmp-6.1.2/lib --extra-include-dirs=/nix/store/5qizrlg2lvg5y2k9z2y0gjbmndndg6cv-vte-0.52.2/include --extra-lib-dirs=/nix/store/5qizrlg2lvg5y2k9z2y0gjbmndndg6cv-vte-0.52.2/lib --extra-include-dirs=/nix/store/vardkjd0j4ibxs6zkiwywb9zs85jf5ya-gnutls-3.6.2-dev/include --extra-lib-dirs=/nix/store/vardkjd0j4ibxs6zkiwywb9zs85jf5ya-gnutls-3.6.2-dev/lib --extra-include-dirs=/nix/store/jv6ldbzn0mk7hskxkirnbjlpkfig25iv-nettle-3.4-dev/include --extra-lib-dirs=/nix/store/jv6ldbzn0mk7hskxkirnbjlpkfig25iv-nettle-3.4-dev/lib --extra-include-dirs=/nix/store/hfb8mwwdacrdr25y1d1hila5f678x0a7-gmp-6.1.2-dev/include --extra-lib-dirs=/nix/store/bi9nx8f8kl8apgd544hkx2dsvlvr4zix-gmp-6.1.2/lib --extra-lib-dirs=/nix/store/vpq1l5g3m3zqa20ssmhsay68jn0ny8l1-nettle-3.4/lib --extra-lib-dirs=/nix/store/vjkc4y6vp3g76bx6b7vsy69nfayy0m05-gnutls-3.6.2/lib --extra-include-dirs=/nix/store/h7aiis2rjnvxmw0fy98jqrb3z6vwgrzh-pcre2-10.31-dev/include --extra-lib-dirs=/nix/store/h7aiis2rjnvxmw0fy98jqrb3z6vwgrzh-pcre2-10.31-dev/lib --extra-lib-dirs=/nix/store/k4mnyqb8209qqv1ipcfjk9zdbp8bjxpr-pcre2-10.31/lib --extra-include-dirs=/nix/store/9a86wy64xwvq8lhgh5ib46f9gzja9lgi-gobject-introspection-1.56.0-dev/include --extra-lib-dirs=/nix/store/9a86wy64xwvq8lhgh5ib46f9gzja9lgi-gobject-introspection-1.56.0-dev/lib --extra-include-dirs=/nix/store/jx5j4h8szw002ijmlzxl91hglfh08hc1-libffi-3.2.1-dev/include --extra-lib-dirs=/nix/store/jx5j4h8szw002ijmlzxl91hglfh08hc1-libffi-3.2.1-dev/lib --extra-lib-dirs=/nix/store/rlg88dc96j16bycaislwxnki4cyknax9-libffi-3.2.1/lib --extra-include-dirs=/nix/store/l1v16k68v3njjw281fbfk20zxsb52q35-glib-2.56.0-dev/include --extra-lib-dirs=/nix/store/l1v16k68v3njjw281fbfk20zxsb52q35-glib-2.56.0-dev/lib --extra-include-dirs=/nix/store/ggdq1si53c6qb0b67lgx145xkndfy4zy-zlib-1.2.11-dev/include --extra-lib-dirs=/nix/store/ggdq1si53c6qb0b67lgx145xkndfy4zy-zlib-1.2.11-dev/lib --extra-lib-dirs=/nix/store/vm7czzwvpwlsd9hkva2y3pr343vbc4zr-zlib-1.2.11/lib --extra-include-dirs=/nix/store/6rbpcw573mmfjnl3r6gyx9c891yvssnv-gettext-0.19.8.1/include --extra-lib-dirs=/nix/store/6rbpcw573mmfjnl3r6gyx9c891yvssnv-gettext-0.19.8.1/lib --extra-include-dirs=/nix/store/6w9snwl61ppkabn5d30bb6bi03sandf8-glibc-iconv-2.27/include --extra-lib-dirs=/nix/store/ycpkd4jxpy913v6fxf4b5mmy9bz81vsy-glib-2.56.0/lib --extra-lib-dirs=/nix/store/iyzhv8i7q8jfp13mb2ii4012zplihf9y-gobject-introspection-1.56.0/lib
Using Parsec parser
Did not find a GI repository for Gdk-3.0 in ["/nix/store/yc8an71h8cah8w6fw0xykjxl68a8j1h7-ghc-8.4.3/share/gir-1.0","/nix/store/3cnh0n698w18l5g933wrx22zvkhcj8ik-ncurses-6.1/share/gir-1.0","/nix/store/yc8an71h8cah8w6fw0xykjxl68a8j1h7-ghc-8.4.3/share/gir-1.0","/nix/store/5pb4a6hv8lc2vfr44ab4mhbljd500csw-pkg-config-0.29.2/share/gir-1.0","/nix/store/9a86wy64xwvq8lhgh5ib46f9gzja9lgi-gobject-introspection-1.56.0-dev/share/gir-1.0","/nix/store/l1v16k68v3njjw281fbfk20zxsb52q35-glib-2.56.0-dev/share/gir-1.0","/nix/store/vm7czzwvpwlsd9hkva2y3pr343vbc4zr-zlib-1.2.11/share/gir-1.0","/nix/store/6rbpcw573mmfjnl3r6gyx9c891yvssnv-gettext-0.19.8.1/share/gir-1.0","/nix/store/ycpkd4jxpy913v6fxf4b5mmy9bz81vsy-glib-2.56.0/share/gir-1.0","/nix/store/iyzhv8i7q8jfp13mb2ii4012zplihf9y-gobject-introspection-1.56.0/share/gir-1.0",
...
```

Maybe what I should actually do is is send a PR to the `gi-vte` package to make sure it says it is also dependent on `gtk`?
