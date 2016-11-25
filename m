From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages that depend on JVM fail to build: "missing C library: jvm"
Date: Fri, 25 Nov 2016 00:44:30 +0000
Message-ID: <20669.c262860363@nixpkgs.nixlore.dev>
In-Reply-To: <20669@nixpkgs.nixlore.dev>
References: <20669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20669#issuecomment-262860363
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extra lib flag looks like it's on the right track, thanks! Still haven't been able to make it work though.

I tried building a version of the `jni` package with that configure flag by adding this to my `config.nix`:

```
  haskellPackageOverrides = self: super: {
    ...
    jni2 = super.jni.override (args: args // {
      mkDerivation = drv: args.mkDerivation (drv // {
        extraLibraries = [ pkgs.openjdk7 ];
        configureFlags = ["--extra-lib-dirs=${pkgs.openjdk7}/lib/openjdk/jre/lib/amd64/server"];
      });
    });
  };
```

I still don't understand exactly how to override package attributes so I'm not 100% sure this is correct, but I think it had the desired effect:

```
configureFlags: --verbose --prefix=/nix/store/qn6qfpxi94wv3vjg75q7x7bli7fp1vwb-jni-0.1 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=clang --package-db=/private/var/folders/my/71d693qj5szdm986z1wj06krlrw5ms/T/nix-build-jni-0.1.drv-0/package.conf.d --ghc-option=-optl=-Wl,-headerpad_max_install_names --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests --extra-lib-dirs=/nix/store/dfmh7qh5hc21wx4v5rxq6as5xjfcj2pq-openjdk-7u60b30/lib/openjdk/jre/lib/amd64/server --extra-include-dirs=/nix/store/dfmh7qh5hc21wx4v5rxq6as5xjfcj2pq-openjdk-7u60b30/include --extra-lib-dirs=/nix/store/dfmh7qh5hc21wx4v5rxq6as5xjfcj2pq-openjdk-7u60b30/lib
```

I'm not sure where all the other flags came from, but it had three that seem relevant:

```
--extra-lib-dirs=/nix/store/dfmh7qh5hc21wx4v5rxq6as5xjfcj2pq-openjdk-7u60b30/lib/openjdk/jre/lib/amd64/server
--extra-include-dirs=/nix/store/dfmh7qh5hc21wx4v5rxq6as5xjfcj2pq-openjdk-7u60b30/include
--extra-lib-dirs=/nix/store/dfmh7qh5hc21wx4v5rxq6as5xjfcj2pq-openjdk-7u60b30/lib
```

However, I'm still getting the same "Missing C library: jvm" error when I actually build the `jni2` package I defined.
