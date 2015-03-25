From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellngPackages.pandoc fails due to broken dependencies
Date: Wed, 25 Mar 2015 18:54:10 +0000
Message-ID: <6979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6979
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building path(s) ‘/nix/store/bardhx10m5amvxq5br71r3rwvamqkccv-haskell-pandoc-1.13.2’
setupCompilerEnvironmentPhase
Building with /nix/store/mzvc69c18zh7lp1j9n60wcfw37rri17s-ghc-7.8.4.
unpacking sources
unpacking source archive /nix/store/5ngzylwgym43iszi85842igrd1p3wnp6-pandoc-1.13.2.tar.gz
source root is pandoc-1.13.2
patching sources
Running jailbreak-cabal to lift version restrictions on build inputs.
compileBuildDriverPhase
setupCompileFlags: -package-db=/Volumes/RAM/nix-build-haskell-pandoc-1.13.2.drv-0/package.conf.d -j4
[1 of 1] Compiling Main             ( Setup.hs, /Volumes/RAM/nix-build-haskell-pandoc-1.13.2.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/bardhx10m5amvxq5br71r3rwvamqkccv-haskell-pandoc-1.13.2 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=clang --package-db=/Volumes/RAM/nix-build-haskell-pandoc-1.13.2.drv-0/package.conf.d --ghc-option=-optl=-Wl,-headerpad_max_install_names --disable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests -fhttps -fmake-pandoc-man-pages
Configuring pandoc-1.13.2...
Flags chosen: old-locale=True, network-uri=True, make-pandoc-man-pages=True,
https=True, trypandoc=False, embed_data_files=False
Dependency Diff -any: using Diff-0.3.1
Dependency HTTP -any: using HTTP-4000.2.19
Dependency HUnit -any: using HUnit-1.2.5.2
Dependency JuicyPixels -any: using JuicyPixels-3.2.3
Dependency QuickCheck -any: using QuickCheck-2.7.6
Dependency SHA -any: using SHA-1.6.4.1
Dependency aeson -any: using aeson-0.8.0.2
Dependency ansi-terminal -any: using ansi-terminal-0.6.2.1
Dependency array -any: using array-0.5.0.0
Dependency base -any: using base-4.7.0.2
Dependency base64-bytestring -any: using base64-bytestring-1.0.0.1
Dependency binary -any: using binary-0.7.1.0
Dependency blaze-html -any: using blaze-html-0.8.0.2
Dependency blaze-markup -any: using blaze-markup-0.7.0.2
Dependency bytestring -any: using bytestring-0.10.4.0
Dependency containers -any: using containers-0.5.5.1
Dependency data-default -any: using data-default-0.5.3
Dependency deepseq-generics -any: using deepseq-generics-0.1.1.2
Dependency directory -any: using directory-1.2.1.0
Dependency executable-path -any: using executable-path-0.0.3
Dependency extensible-exceptions -any: using extensible-exceptions-0.1.1.4
Dependency filepath -any: using filepath-1.3.0.2
Dependency haddock-library -any: using haddock-library-1.1.1
Dependency highlighting-kate -any: using highlighting-kate-0.5.12
Dependency hslua -any: using hslua-0.3.13
Dependency http-client >=0.3.2 && <0.5: using http-client-0.4.9
Dependency http-client-tls ==0.2.*: using http-client-tls-0.2.2
Dependency http-types ==0.8.*: using http-types-0.8.6
Dependency mtl -any: using mtl-2.1.3.1
Dependency network >=2.6: using network-2.6.0.2
Dependency network-uri ==2.6.*: using network-uri-2.6.0.1
Dependency old-locale >=1 && <1.1: using old-locale-1.0.0.6
Dependency old-time -any: using old-time-1.1.0.2
Dependency pandoc -any: using pandoc-1.13.2
Dependency pandoc-types -any: using pandoc-types-1.12.4.2
Dependency parsec -any: using parsec-3.1.9
Dependency process -any: using process-1.2.0.0
Dependency random -any: using random-1.1
Dependency scientific -any: using scientific-0.3.3.8
Dependency syb -any: using syb-0.4.4
Dependency tagsoup -any: using tagsoup-0.13.3
Dependency temporary -any: using temporary-1.2.0.3
Dependency test-framework -any: using test-framework-0.8.1.1
Dependency test-framework-hunit -any: using test-framework-hunit-0.3.0.1
Dependency test-framework-quickcheck2 -any: using
test-framework-quickcheck2-0.3.0.3
Dependency texmath -any: using texmath-0.8.0.2
Dependency text -any: using text-1.2.0.4
Dependency time >=1.2 && <1.5: using time-1.4.2
Dependency unordered-containers -any: using unordered-containers-0.2.5.1
Dependency vector -any: using vector-0.10.12.2
Dependency xml -any: using xml-1.3.14
Dependency yaml -any: using yaml-0.8.10.1
Dependency zip-archive -any: using zip-archive-0.2.3.7
Dependency zlib -any: using zlib-0.5.4.2
Setup: The following installed packages are broken because other packages they
depend on are missing. These broken packages must be rebuilt before they can
be used.
package zip-archive-0.2.3.7 is broken due to missing package
base-4.7.0.2-918c7ac27f65a87103264a9f51652d63,
binary-0.7.1.0-108d06eea2ef05e517f9c1facf10f63c,
bytestring-0.10.4.0-78bc8f2c724c765c78c004a84acf6cc3,
containers-0.5.5.1-d7910f1cd81272c1f31ca9f71d0f206e,
digest-0.0.1.2-228a140c620e07870dbff51b15342736,
directory-1.2.1.0-0a302ab4cd6571d66003330d0ab072d0,
text-1.2.0.4-951eb400bbd823bbdc71e5bec4626949,
time-1.4.2-192d26f44a2c945780bbb921626c3399,
unix-2.7.0.1-aa73e6c5dd95c7c4358624994ecd8b41,
zlib-0.5.4.2-9facfd9c33f3c545a5ec709096bc824f
builder for ‘/nix/store/0b35xiyydxa7l5484dcbvsbg32yyxl5h-haskell-pandoc-1.13.2.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/m0fmwfyl7vhgsbnzqxz0ghfd0avais8q-haskell-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/m0fmwfyl7vhgsbnzqxz0ghfd0avais8q-haskell-env.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6979
