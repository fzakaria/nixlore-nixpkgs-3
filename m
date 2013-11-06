From: "nougad" <nougad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld on MacOS X 10.9 doesn't accept -E and -rpath options anymore
Date: Wed, 06 Nov 2013 15:54:31 +0000
Message-ID: <1157.c27885062@nixpkgs.nixlore.dev>
In-Reply-To: <1157@nixpkgs.nixlore.dev>
References: <1157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1157#issuecomment-27885062
X-GitHub-Login: nougad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-env -i ghc-7.6.3
warning: there are multiple derivations named `ghc-7.6.3'; using the first one
installing `ghc-7.6.3'
these derivations will be built:
  /nix/store/qnm2ryynrx65kkpxqx5fjg7xrj9h75b8-ghc-7.6.3.drv
building path(s) `/nix/store/lw8kdnz7m1b2xwsbqdr19b69098zll09-ghc-7.6.3'
building /nix/store/lw8kdnz7m1b2xwsbqdr19b69098zll09-ghc-7.6.3
unpacking sources
unpacking source archive /nix/store/49skjzfpb5vzp4qxaqp0nyirp67hryxy-ghc-7.6.3-src.tar.bz2
source root is ghc-7.6.3
patching sources
configuring
configure flags: --prefix=/nix/store/lw8kdnz7m1b2xwsbqdr19b69098zll09-ghc-7.6.3 --with-gcc=/nix/store/smk3x4shm3c9s6cz263qhkdjy8yinkcb-gcc-wrapper-4.6.3/bin/gcc --with-macosx-deployment-target=10.5
checking for gfind... no
checking for find... /nix/store/q8q92lpcbqxf1sdbdgiqp79klllm26h2-findutils-4.4.2/bin/find
checking for sort... /nix/store/yq1a2ajx4igi7sr8wv8scr36kvp8607f-coreutils-8.21/bin/sort
checking for ghc... /nix/store/zrpm8a6by1j4kfcp0yg1apqnd7dfdxfr-ghc-7.0.4-binary/bin/ghc
checking version of ghc... 7.0.4
checking build system type... x86_64-apple-darwin13.0.0
checking host system type... x86_64-apple-darwin13.0.0
checking target system type... x86_64-apple-darwin13.0.0
HOST: x86_64-apple-darwin13.0.0
Build platform inferred as: x86_64-apple-darwin
Host platform inferred as: x86_64-apple-darwin
Target platform inferred as: x86_64-apple-darwin
GHC build  : x86_64-apple-darwin
GHC host   : x86_64-apple-darwin
GHC target : x86_64-apple-darwin
configure: Building in-tree ghc-pwd
ld: warning: PIE disabled. Absolute addressing (perhaps -mdynamic-no-pic) not allowed in code signed PIE, but used in ___gmpn_modexact_1c_odd from /nix/store/zrpm8a6by1j4kfcp0yg1apqnd7dfdxfr-ghc-7.0.4-binary/lib/ghc-7.0.4/integer-gmp-0.2.0.3/libHSinteger-gmp-0.2.0.3.a(mode1o.o). To fix this warning, don't compile with -mdynamic-no-pic or link with -Wl,-no_pie
checking for path to top of build tree... /private/var/folders/fc/f1bwrr4n05qfb430d5qndg8w0000gn/T/nix-build-ghc-7.6.3.drv-0/ghc-7.6.3
checking XCode version... ./configure: line 3990: xcodebuild: command not found
not found (too old?)
checking for ld... /nix/store/smk3x4shm3c9s6cz263qhkdjy8yinkcb-gcc-wrapper-4.6.3/bin/ld
checking for nm... /nix/store/3y3300pb3zwywb7qh5mzvxp1gf7za8l1-native-darwin-cctools-wrapper/bin/nm
checking for llc... no
checking for opt... no
checking Mac OS X deployment target... configure: error: Unknown deployment target 10.5
builder for `/nix/store/qnm2ryynrx65kkpxqx5fjg7xrj9h75b8-ghc-7.6.3.drv' failed with exit code 1
error: build of `/nix/store/qnm2ryynrx65kkpxqx5fjg7xrj9h75b8-ghc-7.6.3.drv' failed
```

The `xcodebuild: command not found` is strage because it is in the path:

```
$ which xcodebuild
/usr/bin/xcodebuild

$ cd /private/var/folders/fc/f1bwrr4n05qfb430d5qndg8w0000gn/T/nix-build-ghc-7.6.3.drv-0/ghc-7.6.3
$ xcodebuild -version | grep Xcode | sed "s/Xcode //" # see configure
5.0.1
```

I changed the `--with-macosx-deployment-target=10.5` to 10.9 but same result. Because the `./configure` looks for: `/Developer/SDKs/MacOSX${FP_MACOSX_DEPLOYMENT_TARGET}.sdk`. But it is located at `/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.8.sdk`. I created a symlink `cd /; sudo ln -s /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer .`.

But then I get again the error

```
LD libraries/ghc-prim/dist-install/build/HSghc-prim-0.3.0.0.o
ld: -rpath can only be used when targeting Mac OS X 10.5 or later
```

So I added again:

```
+  '' + stdenv.lib.optionalString stdenv.isDarwin ''
+      export MACOSX_DEPLOYMENT_TARGET=10.5
```

But this leads to the same error again:

```
LD libraries/ghc-prim/dist-install/build/HSghc-prim-0.3.0.0.o
ld: -rpath can only be used when creating a dynamic final linked image
```
