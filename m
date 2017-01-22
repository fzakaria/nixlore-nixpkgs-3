From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: tasty-ant-xml is broken with ghc7103
Date: Sun, 22 Jan 2017 15:30:54 +0000
Message-ID: <22008.c274337663@nixpkgs.nixlore.dev>
In-Reply-To: <22008@nixpkgs.nixlore.dev>
References: <22008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22008#issuecomment-274337663
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos-17.03pre98682.f673243  :
- `nix-env -i -A haskell.packages.ghc802.tasty-ant-xml -f "<nixpkgs>"` works fine
- `nix-env -i -A haskell.packages.ghc801.tasty-ant-xml -f "<nixpkgs>"` works fine
- `nix-env -i -A haskell.packages.ghc7103.tasty-ant-xml -f "<nixpkgs>"` same error

~~~
setupCompilerEnvironmentPhase
Build with /nix/store/09h8x5vbwsv1fnb44z55yxphlvavkszc-ghc-7.10.3.
unpacking sources
unpacking source archive /nix/store/g4bcqr7cpjdfq0d12k86h9j9sb0qw5w9-tasty-ant-xml-1.0.3.tar.gz
source root is tasty-ant-xml-1.0.3
setting SOURCE_DATE_EPOCH to timestamp 1482054684 of file tasty-ant-xml-1.0.3/Test/Tasty/Runners/AntXML.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-tasty-ant-xml-1.0.3.drv-0/package.conf.d -j8 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-tasty-ant-xml-1.0.3.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/qpw1ixhgvncfsral3khvbkprmq6vnjgy-tasty-ant-xml-1.0.3 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-tasty-ant-xml-1.0.3.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/qpw1ixhgvncfsral3khvbkprmq6vnjgy-tasty-ant-xml-1.0.3/lib/ghc-7.10.3/tasty-ant-xml-1.0.3 --enable-split-objs --disable-library-profiling --disable-executable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring tasty-ant-xml-1.0.3...
Setup: At least the following dependencies are missing:
directory >=1.2.6.2, filepath >=1.4.1.0
builder for ‘/nix/store/6rvsrlwzq0030jbsgp1s0y5nma9xq9k2-tasty-ant-xml-1.0.3.drv’ failed with exit code 1
error: build of ‘/nix/store/6rvsrlwzq0030jbsgp1s0y5nma9xq9k2-tasty-ant-xml-1.0.3.drv’ failed
~~~

@woehr  According to https://github.com/peti/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix   `directory` and `filepath` packages are disabled but I don't know why.
Maybe @peti can help you.
