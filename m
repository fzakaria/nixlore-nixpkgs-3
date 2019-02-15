From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC panic on darwin when building the static library of packages that depend on packages that link with libc++
Date: Fri, 15 Feb 2019 21:44:22 +0000
Message-ID: <55848.c464212640@nixpkgs.nixlore.dev>
In-Reply-To: <55848@nixpkgs.nixlore.dev>
References: <55848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55848#issuecomment-464212640
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the GHC panic contains the following message:

> Data.Binary.Get.runGet at position 8: Invalid magic number "INPUT(-l"

If I increase the verbosity of the build I see the following when building package `a` (from my test-case):

```
> nix-build -A haskellPackages.a
...
/nix/store/r348h4r4nsmc534239cgq7m51kyyzzrl-ghc-8.6.3/bin/ghc
  -staticlib
  '-lc++'
  '-L/nix/store/jv40yw2ny28nnpbf860aaqq1dhga0f0r-libc++-5.0.2/lib'
  '-L/nix/store/hgqs9r48niq50xzvgnz7prbykizpy4mk-libc++abi-5.0.2/lib'
  -L/nix/store/r6aijfn3pi3k11rddrw9531pwglhrblr-compiler-rt-5.0.2/lib
  -L/nix/store/0lqb3vjib31xyr8iadc8rib9bpl8mf5m-ncurses-6.1-20181027/lib
  -L/nix/store/0jn6j8ya9zffqd427rjhalhrfqcldalf-gmp-6.1.2/lib
  -L/nix/store/r0wvw1pk9sdylb308zn4hp5j0r6v6ak6-libiconv-osx-10.11.6/lib
  -this-unit-id a-0.1.0.0-CQnIe1qPUVV66BMgXSBVV1
  -hide-all-packages
  -no-auto-link-packages
  -no-user-package-db
  -package-db /private/tmp/nix-build-a-0.1.0.0.drv-0/package.conf.d
  -package-db dist/package.conf.inplace
  -package-id base-4.12.0.0
  dist/build/A.o
  -o dist/build/libHSa-0.1.0.0-CQnIe1qPUVV66BMgXSBVV1-ghc8.6.3.a
  -j1
```

Now look what's inside `libc++.a`:

```
> cat /nix/store/jv40yw2ny28nnpbf860aaqq1dhga0f0r-libc++-5.0.2/lib/libc++.a
INPUT(-lc++_static -lc++abi)
```

Note that the first 8 bytes of this file are `INPUT(-` which is exactly what GHC is panicking about. It seems that GHC is expecting `libc++.a` to be a binary archive while in fact it's some kind of textual reference to the real archive `libc++_static.a` which can be found in the same directory..

```
> ls -la /nix/store/jv40yw2ny28nnpbf860aaqq1dhga0f0r-libc++-5.0.2/lib
total 4896
dr-xr-xr-x  8 root  wheel      256 Dec 31  1969 .
dr-xr-xr-x  5 root  wheel      160 Dec 31  1969 ..
-r-xr-xr-x  1 root  wheel   886132 Dec 31  1969 libc++.1.0.dylib
lrwxr-xr-x  1 root  wheel       16 Dec 31  1969 libc++.1.dylib -> libc++.1.0.dylib
-r--r--r--  1 root  wheel       29 Dec 31  1969 libc++.a
lrwxr-xr-x  1 root  wheel       14 Dec 31  1969 libc++.dylib -> libc++.1.dylib
-r--r--r--  1 root  wheel  1472712 Dec 31  1969 libc++_static.a
-r--r--r--  1 root  wheel   139216 Dec 31  1969 libc++experimental.a
```

Any idea where I can find more information about this `INPUT(-lc++_static -lc++abi)` mechanism?
