From: "garrett-hopper" <garrett-hopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.purescript fails to build
Date: Sat, 16 Mar 2019 21:46:11 +0000
Message-ID: <56025.c473595281@nixpkgs.nixlore.dev>
In-Reply-To: <56025@nixpkgs.nixlore.dev>
References: <56025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56025#issuecomment-473595281
X-GitHub-Login: garrett-hopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is still failing on the latest `nixpkgs-unstable` channel:

It looks like chell `0.4` isn't available:
```
Setup: Encountered missing dependencies:
chell ==0.4.*
```
```
» nix-env -iA unstable.purescript                                                                                                                       ~
installing 'purescript-0.12.3'
these derivations will be built:
  /nix/store/rni4dhgn1n4gnsykvh4sa31bz83cpfjh-zlib-0.6.2.drv
  /nix/store/08ljinirgvnra9rq298xxyjc3fpskh4p-streaming-commons-0.2.1.0.drv
  /nix/store/wgmyqjmx6jv95c1xicf052n52cag601p-uuid-types-1.0.3.drv
  /nix/store/10inl751q0h88807zj8q182g2f0kqg1n-quickcheck-instances-0.3.19.drv
  /nix/store/4qhr09c3rkl20c4ngggyp5nzh29hvdcw-unliftio-0.2.10.drv
  /nix/store/7xwaqygx9jjd7y6i9vdxay03r8b6cll0-vector-builder-0.3.7.2.drv
  /nix/store/h21bpq66vmyv364rjjclcdc36gpj0d8x-vector-th-unbox-0.2.1.6.drv
  /nix/store/9rb2njg49d6vkjcvlm4sfiykv7g6z00d-math-functions-0.3.1.0.drv
  /nix/store/980n3qqyr6gbz3s2cy0pm5pjq0148wbm-mwc-random-0.14.0.0.drv
  /nix/store/ik6nr992mng3m5mp11c01dm9kj3cd6ld-foldl-1.4.5.drv
  /nix/store/q20vppi7da61ya37blddkv35y79gv5dy-vector-algorithms-0.8.0.1.drv
  /nix/store/iibq4dm19kflzndpb9xl22j2pwmq1z87-mono-traversable-1.0.11.0.drv
  /nix/store/p3dkp7wj8xs41hk9ddkc0g0pmn7q6cji-conduit-1.3.1.drv
  /nix/store/m8wvfk9cmydvlsrida5qdkmyqd1sfq23-unix-time-0.4.5.drv
  /nix/store/pgl9s4c04nvddxkp3n7i63kcgvaj1sjn-fast-logger-2.4.13.drv
  /nix/store/ca77qjvrfp1pkhj62kgza5gnixpv1wgj-attoparsec-0.13.2.2.drv
  /nix/store/swvw1baclmwrk875pxbc665yi4pqk5cx-conduit-extra-1.3.1.drv
  /nix/store/1id7nngq0v7bqkpc6z8dpnjdrl09s9hy-monad-logger-0.3.30.drv
  /nix/store/kl4ax0fhv2ks22kzrz97ilaci7fngqfc-system-fileio-0.3.16.4.drv
  /nix/store/cg1vc30mrw4kjvhdvm8r6xrrh18zs6n4-shelly-1.8.0.drv
  /nix/store/56dgrg76kwgrppdpkk1nw4ailjzz6cjq-fsnotify-0.3.0.1.drv
  /nix/store/96b0y10h1wnrlg5s9lwwxlv5grvf3sxi-blaze-html-0.9.1.1.drv
  /nix/store/a3g1cr8084fx7srgj5j34ams5rv23vis-websockets-0.12.5.3.drv
  /nix/store/abc0gmllxhg1bny04rlpd0xv33mjjhkc-http-types-0.12.3.drv
  /nix/store/awvl642nqwl9n0yblajcf7lbbzbrypml-aeson-1.4.2.0.drv
  /nix/store/dlfxjz205vw1r53h5j0la6cchbssx4ma-sourcemap-0.1.6.drv
  /nix/store/g033w480289j6ncwv0z69s90wfp2d4dq-http-date-0.0.8.drv
  /nix/store/jlanf856z4ngqzdympm7y1pfh8vp7q4h-word8-0.1.3.drv
  /nix/store/cwi6crm61k25zwphx5xdhw8mw7rgvnw9-wl-pprint-annotated-0.1.0.1.drv
  /nix/store/skxvaq35v614j6a8i9l7v70z21yqw6al-hedgehog-0.6.1.drv
  /nix/store/kg35fh89v2qipbrw9n3dh0mkp579mdyr-tasty-hedgehog-0.2.0.0.drv
  /nix/store/q47n1a43hgp5sxhm2941fd7gvppkxd5d-bsb-http-chunked-0.0.0.4.drv
  /nix/store/mq07k7ckxdzbadjgg86wlnlr0i8c2si1-aeson-pretty-0.8.7.drv
  /nix/store/rina6xcsq0cz43wic2411b94d2006b6k-http2-1.6.4.drv
  /nix/store/y0vqq2xybnj847k9idfs9aka6p351d7v-vault-0.3.1.2.drv
  /nix/store/sp71h6465mdpjmp09x0y8krb6xm7cklk-wai-3.2.2.drv
  /nix/store/ix7lh1j8rvc2av9rdzp6sad8gc6i13m3-warp-3.2.26.drv
  /nix/store/kfxg02cklcljj0c2l1h4jvy88q98xfr7-aeson-better-errors-0.9.1.0.drv
  /nix/store/pndfpqikgld82491r9i1j0y2nw3wk9nm-css-text-0.1.3.0.drv
  /nix/store/7pikn8cyypfcdhv1c361dp56n27r4ifs-xss-sanitize-0.3.6.drv
  /nix/store/m3grknf9h7xhwdv4r3pxq0zrnc3ksigk-cheapskate-0.1.1.1.drv
  /nix/store/d4drl5lkim3zlg9644i2izj9v0r6779f-wai-logger-2.3.4.drv
  /nix/store/1kzs0hw9mx2v3f56izpipph31y3ykz6r-wai-extra-3.0.25.drv
  /nix/store/fgpsifz8c15fpwvf0mpmr7p6s8ns7qij-wai-app-static-3.1.6.3.drv
  /nix/store/mc2v5lnpnqymm89z23hpgzhc9drjib30-wai-websockets-3.0.1.2.drv
  /nix/store/qv6q481bpck9pxzhrgkg120d5wmpnzaz-bower-json-1.0.0.1.drv
  /nix/store/snp48iy7v71xd6f4q2zvi39g6ci7hfbn-language-javascript-0.6.0.11.drv
  /nix/store/12347msq73yg2ljnv0vxzfii3f7cqbk5-purescript-0.12.3.drv
building '/nix/store/96b0y10h1wnrlg5s9lwwxlv5grvf3sxi-blaze-html-0.9.1.1.drv'...
building '/nix/store/snp48iy7v71xd6f4q2zvi39g6ci7hfbn-language-javascript-0.6.0.11.drv'...
building '/nix/store/ca77qjvrfp1pkhj62kgza5gnixpv1wgj-attoparsec-0.13.2.2.drv'...
building '/nix/store/wgmyqjmx6jv95c1xicf052n52cag601p-uuid-types-1.0.3.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4.
unpacking sources
unpacking source archive /nix/store/mlc1wjhayxc0pa6c5mni5md3hyx02mas-attoparsec-0.13.2.2.tar.gz
source root is attoparsec-0.13.2.2
setting SOURCE_DATE_EPOCH to timestamp 1515797815 of file attoparsec-0.13.2.2/tests/QC/Text/Regressions.hs
patching sources
Replace Cabal file with edited version from http://hackage.haskell.org/package/attoparsec-0.13.2.2/revision/2.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.lhs, /build/Main.o )
Linking Setup ...
setupCompilerEnvironmentPhase
Build with /nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4.
setupCompilerEnvironmentPhase
Build with /nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4.
setupCompilerEnvironmentPhase
Build with /nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4.
unpacking sources
unpacking source archive /nix/store/swd9x18k4bzvbhx1ylhl71w7lyk724xd-blaze-html-0.9.1.1.tar.gz
source root is blaze-html-0.9.1.1
setting SOURCE_DATE_EPOCH to timestamp 1528812906 of file blaze-html-0.9.1.1/CHANGELOG
unpacking sources
unpacking source archive /nix/store/9lr7zgm08cp3fkhsjbz35vihbmwf9g44-language-javascript-0.6.0.11.tar.gz
patching sources
Run jailbreak-cabal to lift version restrictions on build inputs.
source root is language-javascript-0.6.0.11
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j1 -threaded
setting SOURCE_DATE_EPOCH to timestamp 1521150659 of file language-javascript-0.6.0.11/test/unicode.txt
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
Linking Setup ...
unpacking sources
unpacking source archive /nix/store/0pwr88mvi90y19wwglh92zn27p9haych-uuid-types-1.0.3.tar.gz
source root is uuid-types-1.0.3
setting SOURCE_DATE_EPOCH to timestamp 1459626467 of file uuid-types-1.0.3/uuid-types.cabal
patching sources
Replace Cabal file with edited version from http://hackage.haskell.org/package/uuid-types-1.0.3/revision/1.cabal.
Run jailbreak-cabal to lift version restrictions on build inputs.
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/2c1rk841kzl61x601jac69vcr50v7h63-attoparsec-0.13.2.2 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/cii4p4rbvzppwqxf0pypxdlc6q9rkqzm-attoparsec-0.13.2.2-doc/share/doc/attoparsec-0.13.2.2 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/k0y9nrym785l61pjw0lp0qk90v2nbpqs-ncurses-6.1-20190112/lib --extra-lib-dirs=/nix/store/7mrq5v4nnqfkv1ka7a0kdw9mzvqs5w3c-gmp-6.1.2/lib
configuring
configureFlags: --verbose --prefix=/nix/store/h8ppv8adrr5w3iqq83qsl8z1z1n856vf-blaze-html-0.9.1.1 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/57bhdvdxj2875aw718dgi4fjfd4c5rb9-blaze-html-0.9.1.1-doc/share/doc/blaze-html-0.9.1.1 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/k0y9nrym785l61pjw0lp0qk90v2nbpqs-ncurses-6.1-20190112/lib --extra-lib-dirs=/nix/store/7mrq5v4nnqfkv1ka7a0kdw9mzvqs5w3c-gmp-6.1.2/lib
Using Parsec parser
Configuring attoparsec-0.13.2.2...
Flags chosen: developer=False
Dependency array -any: using array-0.5.2.0
Dependency base >=4.2 && <5: using base-4.11.1.0
Dependency bytestring -any: using bytestring-0.10.8.2
Dependency containers -any: using containers-0.5.11.0
Dependency deepseq -any: using deepseq-1.4.3.0
Dependency scientific >=0.3.1 && <0.4: using scientific-0.3.6.2
Dependency text >=1.1.1.3: using text-1.2.3.1
Dependency transformers >=0.2 && <0.4 || >=0.4.1.0 && <0.6: using
transformers-0.5.5.0
configuring
configureFlags: --verbose --prefix=/nix/store/ks0hb4pl3mzs8k3x7vra6qy0s0lkmb0d-language-javascript-0.6.0.11 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/2h7wy53fnw8wyrw6hri4mmw04yqz2k0f-language-javascript-0.6.0.11-doc/share/doc/language-javascript-0.6.0.11 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/k0y9nrym785l61pjw0lp0qk90v2nbpqs-ncurses-6.1-20190112/lib --extra-lib-dirs=/nix/store/7mrq5v4nnqfkv1ka7a0kdw9mzvqs5w3c-gmp-6.1.2/lib
Using Parsec parser
Warning: language-javascript.cabal:8:1: The field "homepage" is specified more
than once at positions 8:1, 16:1
Using Parsec parser
Configuring blaze-html-0.9.1.1...
Dependency HUnit -any: using HUnit-1.6.0.0
Dependency QuickCheck -any: using QuickCheck-2.12.6.1
Dependency base -any: using base-4.11.1.0
Dependency blaze-builder -any: using blaze-builder-0.4.1.0
Dependency blaze-markup -any: using blaze-markup-0.8.2.2
Dependency bytestring -any: using bytestring-0.10.8.2
Dependency containers -any: using containers-0.5.11.0
Dependency test-framework -any: using test-framework-0.8.2.0
Dependency test-framework-hunit -any: using test-framework-hunit-0.3.0.2
Dependency test-framework-quickcheck2 -any: using
test-framework-quickcheck2-0.3.0.5
Dependency text -any: using text-1.2.3.1
Source component graph: component lib
Configured component graph:
    component attoparsec-0.13.2.2-3Y9mKeriK5B4tIhwisN7qa
        include array-0.5.2.0
        include base-4.11.1.0
        include bytestring-0.10.8.2
        include containers-0.5.11.0
        include deepseq-1.4.3.0
        include scientific-0.3.6.2-2rdqAtsBDD8CzIuIG8zHMi
        include transformers-0.5.5.0
        include text-1.2.3.1
Linked component graph:
    unit attoparsec-0.13.2.2-3Y9mKeriK5B4tIhwisN7qa
        include array-0.5.2.0
        include base-4.11.1.0
        include bytestring-0.10.8.2
        include containers-0.5.11.0
        include deepseq-1.4.3.0
        include scientific-0.3.6.2-2rdqAtsBDD8CzIuIG8zHMi
        include transformers-0.5.5.0
        include text-1.2.3.1
        Data.Attoparsec=attoparsec-0.13.2.2-3Y9mKeriK5B4tIhwisN7qa:Data.Attoparsec,Data.Attoparsec.ByteString=attoparsec-0.13.2.2-3Y9mKeriK5B4tIhwisN7qa:Data.Attoparsec.ByteString,Data.Attoparsec.ByteString.Char8=attoparsec-0.13.2.2-3Y9mKeriK5B4tIhwisN7qa:Data.Attoparsec.ByteString.Char8,Data.Attoparsec.ByteString.Lazy=attoparsec-0.13.2.2-3Y9mKeriK5B4tIhwisN7qa:Data.Attoparsec.ByteString.Lazy,Data.Attoparsec.Char8=attoparsec-0.13.2.2-3Y9mKeriK5B4tIhwisN7qa:Data.Attoparsec.Char8,Data.Attoparsec.Combinator=attoparsec-0.13.2.2-3Y9mKeriK5B4tIhwisN7qa:Data.Attoparsec.Combinator,Data.Attoparsec.Internal=attoparsec-0.13.2.2-3Y9mKeriK5B4tIhwisN7qa:Data.Attoparsec.Internal,Data.Attoparsec.Internal.Types=attoparsec-0.13.2.2-3Y9mKeriK5B4tIhwisN7qa:Data.Attoparsec.Internal.Types,Data.Attoparsec.Lazy=attoparsec-0.13.2.2-3Y9mKeriK5B4tIhwisN7qa:Data.Attoparsec.Lazy,Data.Attoparsec.Number=attoparsec-0.13.2.2-3Y9mKeriK5B4tIhwisN7qa:Data.Attoparsec.Number,Data.Attoparsec.Text=attoparsec-0.13.2.2-3Y9mKeriK5B4tIhwisN7qa:Data.Attoparsec.Text,Data.Attoparsec.Text.Lazy=attoparsec-0.13.2.2-3Y9mKeriK5B4tIhwisN7qa:Data.Attoparsec.Text.Lazy,Data.Attoparsec.Types=attoparsec-0.13.2.2-3Y9mKeriK5B4tIhwisN7qa:Data.Attoparsec.Types,Data.Attoparsec.Zepto=attoparsec-0.13.2.2-3Y9mKeriK5B4tIhwisN7qa:Data.Attoparsec.Zepto
Ready component graph:
    definite attoparsec-0.13.2.2-3Y9mKeriK5B4tIhwisN7qa
        depends array-0.5.2.0
        depends base-4.11.1.0
        depends bytestring-0.10.8.2
        depends containers-0.5.11.0
        depends deepseq-1.4.3.0
        depends scientific-0.3.6.2-2rdqAtsBDD8CzIuIG8zHMi
        depends transformers-0.5.5.0
        depends text-1.2.3.1
Using Cabal-2.2.0.1 compiled by ghc-8.4
Using compiler: ghc-8.4.4
Using install prefix:
/nix/store/2c1rk841kzl61x601jac69vcr50v7h63-attoparsec-0.13.2.2
Executables installed in:
/nix/store/2c1rk841kzl61x601jac69vcr50v7h63-attoparsec-0.13.2.2/bin
Libraries installed in:
/nix/store/2c1rk841kzl61x601jac69vcr50v7h63-attoparsec-0.13.2.2/lib/ghc-8.4.4/x86_64-linux-ghc-8.4.4/attoparsec-0.13.2.2-3Y9mKeriK5B4tIhwisN7qa
Dynamic Libraries installed in:
/nix/store/2c1rk841kzl61x601jac69vcr50v7h63-attoparsec-0.13.2.2/lib/ghc-8.4.4/x86_64-linux-ghc-8.4.4
Private executables installed in:
/nix/store/2c1rk841kzl61x601jac69vcr50v7h63-attoparsec-0.13.2.2/libexec/x86_64-linux-ghc-8.4.4/attoparsec-0.13.2.2
Data files installed in:
/nix/store/2c1rk841kzl61x601jac69vcr50v7h63-attoparsec-0.13.2.2/share/x86_64-linux-ghc-8.4.4/attoparsec-0.13.2.2
Documentation installed in:
/nix/store/cii4p4rbvzppwqxf0pypxdlc6q9rkqzm-attoparsec-0.13.2.2-doc/share/doc/attoparsec-0.13.2.2
Configuration files installed in:
/nix/store/2c1rk841kzl61x601jac69vcr50v7h63-attoparsec-0.13.2.2/etc
No alex found
Using ar found on system at:
/nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 7.4.0 given by user at:
/nix/store/ghzg4kg0sjif58smj2lfm2bdvjwim85y-gcc-wrapper-7.4.0/bin/gcc
Using ghc version 8.4.4 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/ghc
Using ghc-pkg version 8.4.4 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.20.0 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/hpc
Using hsc2hs version 0.68.3 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/29kbhndykqc5l5rhzyhmp1a8jwry1r3v-hscolour-1.24.4/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/rbpyfy6413aqpik9aj6p3a2syd1mda68-binutils-wrapper-2.31.1/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using runghc version 8.4.4 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/runghc
Using strip version 2.31 found on system at:
/nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/strip
Using tar found on system at:
/nix/store/wmxqm38g1y1y7sd7s9vg7an3klffaiyz-gnutar-1.31/bin/tar
No uhc found
building
Preprocessing library for attoparsec-0.13.2.2..
Building library for attoparsec-0.13.2.2..
Source component graph:
    component test:blaze-html-tests
    component lib
Configured component graph:
    component blaze-html-0.9.1.1-5Z7RjzAGO231WQE7HkjPUA-blaze-html-tests
        include HUnit-1.6.0.0-4eSvtfBsglEEqEbga3oZZx
        include QuickCheck-2.12.6.1-2qVM4fPPUpC5kpwM8zqTkj
        include containers-0.5.11.0
        include test-framework-0.8.2.0-68Az1OM1pKWegRcbt7GNG
        include test-framework-hunit-0.3.0.2-HF8TX2jaUAk7ul1jbGY0Z9
        include test-framework-quickcheck2-0.3.0.5-7vAYsQFUewWGF7Qd7mIO1g
        include base-4.11.1.0
        include blaze-builder-0.4.1.0-6jxx0Dbkc5XH2pOGGVwVT5
        include blaze-markup-0.8.2.2-8sqUHI2g8UHDpTqjfWemtv
        include bytestring-0.10.8.2
        include text-1.2.3.1
    component blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp
        include base-4.11.1.0
        include blaze-builder-0.4.1.0-6jxx0Dbkc5XH2pOGGVwVT5
        include blaze-markup-0.8.2.2-8sqUHI2g8UHDpTqjfWemtv
        include bytestring-0.10.8.2
        include text-1.2.3.1
Linked component graph:
    unit blaze-html-0.9.1.1-5Z7RjzAGO231WQE7HkjPUA-blaze-html-tests
        include HUnit-1.6.0.0-4eSvtfBsglEEqEbga3oZZx
        include QuickCheck-2.12.6.1-2qVM4fPPUpC5kpwM8zqTkj
        include containers-0.5.11.0
        include test-framework-0.8.2.0-68Az1OM1pKWegRcbt7GNG
        include test-framework-hunit-0.3.0.2-HF8TX2jaUAk7ul1jbGY0Z9
        include test-framework-quickcheck2-0.3.0.5-7vAYsQFUewWGF7Qd7mIO1g
        include base-4.11.1.0
        include blaze-builder-0.4.1.0-6jxx0Dbkc5XH2pOGGVwVT5
        include blaze-markup-0.8.2.2-8sqUHI2g8UHDpTqjfWemtv
        include bytestring-0.10.8.2
        include text-1.2.3.1
    unit blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp
        include base-4.11.1.0
        include blaze-builder-0.4.1.0-6jxx0Dbkc5XH2pOGGVwVT5
        include blaze-markup-0.8.2.2-8sqUHI2g8UHDpTqjfWemtv
        include bytestring-0.10.8.2
        include text-1.2.3.1
        Text.Blaze.Html=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.Html,Text.Blaze.Html.Renderer.Pretty=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.Html.Renderer.Pretty,Text.Blaze.Html.Renderer.String=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.Html.Renderer.String,Text.Blaze.Html.Renderer.Text=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.Html.Renderer.Text,Text.Blaze.Html.Renderer.Utf8=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.Html.Renderer.Utf8,Text.Blaze.Html4.FrameSet=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.Html4.FrameSet,Text.Blaze.Html4.FrameSet.Attributes=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.Html4.FrameSet.Attributes,Text.Blaze.Html4.Strict=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.Html4.Strict,Text.Blaze.Html4.Strict.Attributes=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.Html4.Strict.Attributes,Text.Blaze.Html4.Transitional=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.Html4.Transitional,Text.Blaze.Html4.Transitional.Attributes=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.Html4.Transitional.Attributes,Text.Blaze.Html5=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.Html5,Text.Blaze.Html5.Attributes=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.Html5.Attributes,Text.Blaze.XHtml1.FrameSet=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.XHtml1.FrameSet,Text.Blaze.XHtml1.FrameSet.Attributes=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.XHtml1.FrameSet.Attributes,Text.Blaze.XHtml1.Strict=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.XHtml1.Strict,Text.Blaze.XHtml1.Strict.Attributes=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.XHtml1.Strict.Attributes,Text.Blaze.XHtml1.Transitional=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.XHtml1.Transitional,Text.Blaze.XHtml1.Transitional.Attributes=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.XHtml1.Transitional.Attributes,Text.Blaze.XHtml5=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.XHtml5,Text.Blaze.XHtml5.Attributes=blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp:Text.Blaze.XHtml5.Attributes
Ready component graph:
    definite blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp
        depends base-4.11.1.0
        depends blaze-builder-0.4.1.0-6jxx0Dbkc5XH2pOGGVwVT5
        depends blaze-markup-0.8.2.2-8sqUHI2g8UHDpTqjfWemtv
        depends bytestring-0.10.8.2
        depends text-1.2.3.1
    definite blaze-html-0.9.1.1-5Z7RjzAGO231WQE7HkjPUA-blaze-html-tests
        depends HUnit-1.6.0.0-4eSvtfBsglEEqEbga3oZZx
        depends QuickCheck-2.12.6.1-2qVM4fPPUpC5kpwM8zqTkj
        depends containers-0.5.11.0
        depends test-framework-0.8.2.0-68Az1OM1pKWegRcbt7GNG
        depends test-framework-hunit-0.3.0.2-HF8TX2jaUAk7ul1jbGY0Z9
        depends test-framework-quickcheck2-0.3.0.5-7vAYsQFUewWGF7Qd7mIO1g
        depends base-4.11.1.0
        depends blaze-builder-0.4.1.0-6jxx0Dbkc5XH2pOGGVwVT5
        depends blaze-markup-0.8.2.2-8sqUHI2g8UHDpTqjfWemtv
        depends bytestring-0.10.8.2
        depends text-1.2.3.1
Using Cabal-2.2.0.1 compiled by ghc-8.4
Using compiler: ghc-8.4.4
Using install prefix:
/nix/store/h8ppv8adrr5w3iqq83qsl8z1z1n856vf-blaze-html-0.9.1.1
Executables installed in:
/nix/store/h8ppv8adrr5w3iqq83qsl8z1z1n856vf-blaze-html-0.9.1.1/bin
Libraries installed in:
/nix/store/h8ppv8adrr5w3iqq83qsl8z1z1n856vf-blaze-html-0.9.1.1/lib/ghc-8.4.4/x86_64-linux-ghc-8.4.4/blaze-html-0.9.1.1-GthdYnOn9Bl8CrZux1Pnzp
Dynamic Libraries installed in:
/nix/store/h8ppv8adrr5w3iqq83qsl8z1z1n856vf-blaze-html-0.9.1.1/lib/ghc-8.4.4/x86_64-linux-ghc-8.4.4
Private executables installed in:
/nix/store/h8ppv8adrr5w3iqq83qsl8z1z1n856vf-blaze-html-0.9.1.1/libexec/x86_64-linux-ghc-8.4.4/blaze-html-0.9.1.1
Data files installed in:
/nix/store/h8ppv8adrr5w3iqq83qsl8z1z1n856vf-blaze-html-0.9.1.1/share/x86_64-linux-ghc-8.4.4/blaze-html-0.9.1.1
Documentation installed in:
/nix/store/57bhdvdxj2875aw718dgi4fjfd4c5rb9-blaze-html-0.9.1.1-doc/share/doc/blaze-html-0.9.1.1
Configuration files installed in:
/nix/store/h8ppv8adrr5w3iqq83qsl8z1z1n856vf-blaze-html-0.9.1.1/etc
No alex found
Using ar found on system at:
/nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 7.4.0 given by user at:
/nix/store/ghzg4kg0sjif58smj2lfm2bdvjwim85y-gcc-wrapper-7.4.0/bin/gcc
Using ghc version 8.4.4 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/ghc
Using ghc-pkg version 8.4.4 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.20.0 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/hpc
Using hsc2hs version 0.68.3 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/29kbhndykqc5l5rhzyhmp1a8jwry1r3v-hscolour-1.24.4/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/rbpyfy6413aqpik9aj6p3a2syd1mda68-binutils-wrapper-2.31.1/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using runghc version 8.4.4 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/runghc
Using strip version 2.31 found on system at:
/nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/strip
Using tar found on system at:
/nix/store/wmxqm38g1y1y7sd7s9vg7an3klffaiyz-gnutar-1.31/bin/tar
No uhc found
building
Configuring language-javascript-0.6.0.11...
Dependency Cabal >=1.9.2: using Cabal-2.2.0.1
Dependency QuickCheck >=2: using QuickCheck-2.12.6.1
Dependency array >=0.3: using array-0.5.2.0
Dependency base ==4.*: using base-4.11.1.0
Dependency blaze-builder >=0.2: using blaze-builder-0.4.1.0
Dependency bytestring >=0.9.1: using bytestring-0.10.8.2
Dependency containers >=0.2: using containers-0.5.11.0
Dependency hspec -any: using hspec-2.6.1
Dependency language-javascript -any: using language-javascript-0.6.0.11
Dependency mtl >=1.1: using mtl-2.2.2
Dependency text >=1.2: using text-1.2.3.1
Dependency utf8-light >=0.4: using utf8-light-0.4.2
Dependency utf8-string >=0.3.7 && <2: using utf8-string-1.0.1.1
Preprocessing library for blaze-html-0.9.1.1..
Building library for blaze-html-0.9.1.1..
[ 1 of 21] Compiling Text.Blaze.Html  ( src/Text/Blaze/Html.hs, dist/build/Text/Blaze/Html.o )
[ 1 of 21] Compiling Data.Attoparsec.ByteString.FastSet ( Data/Attoparsec/ByteString/FastSet.hs, dist/build/Data/Attoparsec/ByteString/FastSet.o )
configuring
configureFlags: --verbose --prefix=/nix/store/7c58j9z4a3pklg0ckrx6xpxcxz4r8fj7-uuid-types-1.0.3 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/9qz0wzsbxz36cz6h0xc4rsh7pwfs0db7-uuid-types-1.0.3-doc/share/doc/uuid-types-1.0.3 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/k0y9nrym785l61pjw0lp0qk90v2nbpqs-ncurses-6.1-20190112/lib --extra-lib-dirs=/nix/store/7mrq5v4nnqfkv1ka7a0kdw9mzvqs5w3c-gmp-6.1.2/lib
[ 2 of 21] Compiling Text.Blaze.Html.Renderer.Pretty ( src/Text/Blaze/Html/Renderer/Pretty.hs, dist/build/Text/Blaze/Html/Renderer/Pretty.o )
[ 3 of 21] Compiling Text.Blaze.Html.Renderer.String ( src/Text/Blaze/Html/Renderer/String.hs, dist/build/Text/Blaze/Html/Renderer/String.o )
Source component graph:
    component lib
    component test:testsuite dependency lib
Configured component graph:
    component language-javascript-0.6.0.11-KumftpllIhvHXwTW9ec81k
        include base-4.11.1.0
        include array-0.5.2.0
        include mtl-2.2.2
        include containers-0.5.11.0
        include blaze-builder-0.4.1.0-6jxx0Dbkc5XH2pOGGVwVT5
        include bytestring-0.10.8.2
        include text-1.2.3.1
        include utf8-string-1.0.1.1-LRSjvSC6FZkKPp48Qszoj8
    component language-javascript-0.6.0.11-31KeCAtK69fEBLzx9TCD4A-testsuite
        include base-4.11.1.0
        include Cabal-2.2.0.1
        include QuickCheck-2.12.6.1-2qVM4fPPUpC5kpwM8zqTkj
        include hspec-2.6.1-4NF2HIVaKlRHxoPseintvk
        include array-0.5.2.0
        include utf8-light-0.4.2-5U13LvXgXqlBIMGQNSFN90
        include containers-0.5.11.0
        include mtl-2.2.2
        include utf8-string-1.0.1.1-LRSjvSC6FZkKPp48Qszoj8
        include bytestring-0.10.8.2
        include blaze-builder-0.4.1.0-6jxx0Dbkc5XH2pOGGVwVT5
        include language-javascript-0.6.0.11-KumftpllIhvHXwTW9ec81k
Linked component graph:
    unit language-javascript-0.6.0.11-KumftpllIhvHXwTW9ec81k
        include base-4.11.1.0
        include array-0.5.2.0
        include mtl-2.2.2
        include containers-0.5.11.0
        include blaze-builder-0.4.1.0-6jxx0Dbkc5XH2pOGGVwVT5
        include bytestring-0.10.8.2
        include text-1.2.3.1
        include utf8-string-1.0.1.1-LRSjvSC6FZkKPp48Qszoj8
        Language.JavaScript.Parser=language-javascript-0.6.0.11-KumftpllIhvHXwTW9ec81k:Language.JavaScript.Parser,Language.JavaScript.Parser.AST=language-javascript-0.6.0.11-KumftpllIhvHXwTW9ec81k:Language.JavaScript.Parser.AST,Language.JavaScript.Parser.Grammar5=language-javascript-0.6.0.11-KumftpllIhvHXwTW9ec81k:Language.JavaScript.Parser.Grammar5,Language.JavaScript.Parser.Lexer=language-javascript-0.6.0.11-KumftpllIhvHXwTW9ec81k:Language.JavaScript.Parser.Lexer,Language.JavaScript.Parser.Parser=language-javascript-0.6.0.11-KumftpllIhvHXwTW9ec81k:Language.JavaScript.Parser.Parser,Language.JavaScript.Parser.SrcLocation=language-javascript-0.6.0.11-KumftpllIhvHXwTW9ec81k:Language.JavaScript.Parser.SrcLocation,Language.JavaScript.Pretty.Printer=language-javascript-0.6.0.11-KumftpllIhvHXwTW9ec81k:Language.JavaScript.Pretty.Printer,Language.JavaScript.Process.Minify=language-javascript-0.6.0.11-KumftpllIhvHXwTW9ec81k:Language.JavaScript.Process.Minify
    unit language-javascript-0.6.0.11-31KeCAtK69fEBLzx9TCD4A-testsuite
        include base-4.11.1.0
        include Cabal-2.2.0.1
        include QuickCheck-2.12.6.1-2qVM4fPPUpC5kpwM8zqTkj
        include hspec-2.6.1-4NF2HIVaKlRHxoPseintvk
        include array-0.5.2.0
        include utf8-light-0.4.2-5U13LvXgXqlBIMGQNSFN90
        include containers-0.5.11.0
        include mtl-2.2.2
        include utf8-string-1.0.1.1-LRSjvSC6FZkKPp48Qszoj8
        include bytestring-0.10.8.2
        include blaze-builder-0.4.1.0-6jxx0Dbkc5XH2pOGGVwVT5
        include language-javascript-0.6.0.11-KumftpllIhvHXwTW9ec81k
Ready component graph:
    definite language-javascript-0.6.0.11-KumftpllIhvHXwTW9ec81k
        depends base-4.11.1.0
        depends array-0.5.2.0
        depends mtl-2.2.2
        depends containers-0.5.11.0
        depends blaze-builder-0.4.1.0-6jxx0Dbkc5XH2pOGGVwVT5
        depends bytestring-0.10.8.2
        depends text-1.2.3.1
        depends utf8-string-1.0.1.1-LRSjvSC6FZkKPp48Qszoj8
    definite language-javascript-0.6.0.11-31KeCAtK69fEBLzx9TCD4A-testsuite
        depends base-4.11.1.0
        depends Cabal-2.2.0.1
        depends QuickCheck-2.12.6.1-2qVM4fPPUpC5kpwM8zqTkj
        depends hspec-2.6.1-4NF2HIVaKlRHxoPseintvk
        depends array-0.5.2.0
        depends utf8-light-0.4.2-5U13LvXgXqlBIMGQNSFN90
        depends containers-0.5.11.0
        depends mtl-2.2.2
        depends utf8-string-1.0.1.1-LRSjvSC6FZkKPp48Qszoj8
        depends bytestring-0.10.8.2
        depends blaze-builder-0.4.1.0-6jxx0Dbkc5XH2pOGGVwVT5
        depends language-javascript-0.6.0.11-KumftpllIhvHXwTW9ec81k
Using Cabal-2.2.0.1 compiled by ghc-8.4
Using compiler: ghc-8.4.4
Using install prefix:
/nix/store/ks0hb4pl3mzs8k3x7vra6qy0s0lkmb0d-language-javascript-0.6.0.11
Executables installed in:
/nix/store/ks0hb4pl3mzs8k3x7vra6qy0s0lkmb0d-language-javascript-0.6.0.11/bin
Libraries installed in:
/nix/store/ks0hb4pl3mzs8k3x7vra6qy0s0lkmb0d-language-javascript-0.6.0.11/lib/ghc-8.4.4/x86_64-linux-ghc-8.4.4/language-javascript-0.6.0.11-KumftpllIhvHXwTW9ec81k
Dynamic Libraries installed in:
/nix/store/ks0hb4pl3mzs8k3x7vra6qy0s0lkmb0d-language-javascript-0.6.0.11/lib/ghc-8.4.4/x86_64-linux-ghc-8.4.4
Private executables installed in:
/nix/store/ks0hb4pl3mzs8k3x7vra6qy0s0lkmb0d-language-javascript-0.6.0.11/libexec/x86_64-linux-ghc-8.4.4/language-javascript-0.6.0.11
Data files installed in:
/nix/store/ks0hb4pl3mzs8k3x7vra6qy0s0lkmb0d-language-javascript-0.6.0.11/share/x86_64-linux-ghc-8.4.4/language-javascript-0.6.0.11
Documentation installed in:
/nix/store/2h7wy53fnw8wyrw6hri4mmw04yqz2k0f-language-javascript-0.6.0.11-doc/share/doc/language-javascript-0.6.0.11
Configuration files installed in:
/nix/store/ks0hb4pl3mzs8k3x7vra6qy0s0lkmb0d-language-javascript-0.6.0.11/etc
Using alex version 3.2.4 found on system at:
/nix/store/0hs1ia2vph9jz61a3azsn43rilcqn7m1-alex-3.2.4/bin/alex
Using ar found on system at:
/nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 7.4.0 given by user at:
/nix/store/ghzg4kg0sjif58smj2lfm2bdvjwim85y-gcc-wrapper-7.4.0/bin/gcc
Using ghc version 8.4.4 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/ghc
Using ghc-pkg version 8.4.4 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.20.0 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/haddock
Using happy version 1.19.9 found on system at:
/nix/store/d7ndldivsi82r5xg4p82qm2jx2rvr5jv-happy-1.19.9/bin/happy
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/hpc
Using hsc2hs version 0.68.3 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/29kbhndykqc5l5rhzyhmp1a8jwry1r3v-hscolour-1.24.4/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/rbpyfy6413aqpik9aj6p3a2syd1mda68-binutils-wrapper-2.31.1/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using runghc version 8.4.4 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/runghc
Using strip version 2.31 found on system at:
/nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/strip
Using tar found on system at:
/nix/store/wmxqm38g1y1y7sd7s9vg7an3klffaiyz-gnutar-1.31/bin/tar
No uhc found
building
[ 4 of 21] Compiling Text.Blaze.Html.Renderer.Text ( src/Text/Blaze/Html/Renderer/Text.hs, dist/build/Text/Blaze/Html/Renderer/Text.o )
Preprocessing library for language-javascript-0.6.0.11..
[ 5 of 21] Compiling Text.Blaze.Html.Renderer.Utf8 ( src/Text/Blaze/Html/Renderer/Utf8.hs, dist/build/Text/Blaze/Html/Renderer/Utf8.o )
[ 6 of 21] Compiling Text.Blaze.Html4.FrameSet ( src/Text/Blaze/Html4/FrameSet.hs, dist/build/Text/Blaze/Html4/FrameSet.o )
[ 2 of 21] Compiling Data.Attoparsec.Internal.Fhthagn ( Data/Attoparsec/Internal/Fhthagn.hs, dist/build/Data/Attoparsec/Internal/Fhthagn.o )
[ 3 of 21] Compiling Data.Attoparsec.ByteString.Buffer ( Data/Attoparsec/ByteString/Buffer.hs, dist/build/Data/Attoparsec/ByteString/Buffer.o )
Using Parsec parser
Configuring uuid-types-1.0.3...
Dependency HUnit -any: using HUnit-1.6.0.0
Dependency QuickCheck -any: using QuickCheck-2.12.6.1
Dependency base -any: using base-4.11.1.0
Dependency binary -any: using binary-0.8.5.1
Dependency bytestring -any: using bytestring-0.10.8.2
Dependency deepseq -any: using deepseq-1.4.3.0
Dependency hashable -any: using hashable-1.2.7.0
Dependency random -any: using random-1.1
Dependency tasty -any: using tasty-1.2
Dependency tasty-hunit -any: using tasty-hunit-0.10.0.1
Dependency tasty-quickcheck -any: using tasty-quickcheck-0.10
Dependency text -any: using text-1.2.3.1
Dependency uuid-types -any: using uuid-types-1.0.3
[ 4 of 21] Compiling Data.Attoparsec.Number ( Data/Attoparsec/Number.hs, dist/build/Data/Attoparsec/Number.o )
Source component graph:
    component lib
    component test:testuuid dependency lib
Configured component graph:
    component uuid-types-1.0.3-9bh38WmOJakK4m0UHgmZ5K
        include base-4.11.1.0
        include binary-0.8.5.1
        include bytestring-0.10.8.2
        include deepseq-1.4.3.0
        include hashable-1.2.7.0-EwwYOkTWioSEpFl4iY8Krg
        include random-1.1-9LLJAJa4iQFLJiLXBOBXBV
        include text-1.2.3.1
    component uuid-types-1.0.3-BJa5Jo3yfS8LfjotL9JGej-testuuid
        include base-4.11.1.0
        include uuid-types-1.0.3-9bh38WmOJakK4m0UHgmZ5K
        include bytestring-0.10.8.2
        include HUnit-1.6.0.0-4eSvtfBsglEEqEbga3oZZx
        include QuickCheck-2.12.6.1-2qVM4fPPUpC5kpwM8zqTkj
        include tasty-1.2-7vEAmS413H0FdgoEfBSKVU
        include tasty-hunit-0.10.0.1-16JGmEZXiEyEb3r6cdJSjw
        include tasty-quickcheck-0.10-5PB39D6oCtjiAPtQNfUla
Linked component graph:
    unit uuid-types-1.0.3-9bh38WmOJakK4m0UHgmZ5K
        include base-4.11.1.0
        include binary-0.8.5.1
        include bytestring-0.10.8.2
        include deepseq-1.4.3.0
        include hashable-1.2.7.0-EwwYOkTWioSEpFl4iY8Krg
        include random-1.1-9LLJAJa4iQFLJiLXBOBXBV
        include text-1.2.3.1
        Data.UUID.Types=uuid-types-1.0.3-9bh38WmOJakK4m0UHgmZ5K:Data.UUID.Types,Data.UUID.Types.Internal=uuid-types-1.0.3-9bh38WmOJakK4m0UHgmZ5K:Data.UUID.Types.Internal,Data.UUID.Types.Internal.Builder=uuid-types-1.0.3-9bh38WmOJakK4m0UHgmZ5K:Data.UUID.Types.Internal.Builder
    unit uuid-types-1.0.3-BJa5Jo3yfS8LfjotL9JGej-testuuid
        include base-4.11.1.0
        include uuid-types-1.0.3-9bh38WmOJakK4m0UHgmZ5K
        include bytestring-0.10.8.2
        include HUnit-1.6.0.0-4eSvtfBsglEEqEbga3oZZx
        include QuickCheck-2.12.6.1-2qVM4fPPUpC5kpwM8zqTkj
        include tasty-1.2-7vEAmS413H0FdgoEfBSKVU
        include tasty-hunit-0.10.0.1-16JGmEZXiEyEb3r6cdJSjw
        include tasty-quickcheck-0.10-5PB39D6oCtjiAPtQNfUla
Ready component graph:
    definite uuid-types-1.0.3-9bh38WmOJakK4m0UHgmZ5K
        depends base-4.11.1.0
        depends binary-0.8.5.1
        depends bytestring-0.10.8.2
        depends deepseq-1.4.3.0
        depends hashable-1.2.7.0-EwwYOkTWioSEpFl4iY8Krg
        depends random-1.1-9LLJAJa4iQFLJiLXBOBXBV
        depends text-1.2.3.1
    definite uuid-types-1.0.3-BJa5Jo3yfS8LfjotL9JGej-testuuid
        depends base-4.11.1.0
        depends uuid-types-1.0.3-9bh38WmOJakK4m0UHgmZ5K
        depends bytestring-0.10.8.2
        depends HUnit-1.6.0.0-4eSvtfBsglEEqEbga3oZZx
        depends QuickCheck-2.12.6.1-2qVM4fPPUpC5kpwM8zqTkj
        depends tasty-1.2-7vEAmS413H0FdgoEfBSKVU
        depends tasty-hunit-0.10.0.1-16JGmEZXiEyEb3r6cdJSjw
        depends tasty-quickcheck-0.10-5PB39D6oCtjiAPtQNfUla
Using Cabal-2.2.0.1 compiled by ghc-8.4
Using compiler: ghc-8.4.4
Using install prefix:
/nix/store/7c58j9z4a3pklg0ckrx6xpxcxz4r8fj7-uuid-types-1.0.3
Executables installed in:
/nix/store/7c58j9z4a3pklg0ckrx6xpxcxz4r8fj7-uuid-types-1.0.3/bin
Libraries installed in:
/nix/store/7c58j9z4a3pklg0ckrx6xpxcxz4r8fj7-uuid-types-1.0.3/lib/ghc-8.4.4/x86_64-linux-ghc-8.4.4/uuid-types-1.0.3-9bh38WmOJakK4m0UHgmZ5K
Dynamic Libraries installed in:
/nix/store/7c58j9z4a3pklg0ckrx6xpxcxz4r8fj7-uuid-types-1.0.3/lib/ghc-8.4.4/x86_64-linux-ghc-8.4.4
Private executables installed in:
/nix/store/7c58j9z4a3pklg0ckrx6xpxcxz4r8fj7-uuid-types-1.0.3/libexec/x86_64-linux-ghc-8.4.4/uuid-types-1.0.3
Data files installed in:
/nix/store/7c58j9z4a3pklg0ckrx6xpxcxz4r8fj7-uuid-types-1.0.3/share/x86_64-linux-ghc-8.4.4/uuid-types-1.0.3
Documentation installed in:
/nix/store/9qz0wzsbxz36cz6h0xc4rsh7pwfs0db7-uuid-types-1.0.3-doc/share/doc/uuid-types-1.0.3
Configuration files installed in:
/nix/store/7c58j9z4a3pklg0ckrx6xpxcxz4r8fj7-uuid-types-1.0.3/etc
No alex found
Using ar found on system at:
/nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 7.4.0 given by user at:
/nix/store/ghzg4kg0sjif58smj2lfm2bdvjwim85y-gcc-wrapper-7.4.0/bin/gcc
Using ghc version 8.4.4 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/ghc
Using ghc-pkg version 8.4.4 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.20.0 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/hpc
Using hsc2hs version 0.68.3 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/29kbhndykqc5l5rhzyhmp1a8jwry1r3v-hscolour-1.24.4/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/rbpyfy6413aqpik9aj6p3a2syd1mda68-binutils-wrapper-2.31.1/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using runghc version 8.4.4 found on system at:
/nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4/bin/runghc
Using strip version 2.31 found on system at:
/nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/strip
Using tar found on system at:
/nix/store/wmxqm38g1y1y7sd7s9vg7an3klffaiyz-gnutar-1.31/bin/tar
No uhc found
building
Preprocessing library for uuid-types-1.0.3..
Building library for uuid-types-1.0.3..
[1 of 3] Compiling Data.UUID.Types.Internal.Builder ( Data/UUID/Types/Internal/Builder.hs, dist/build/Data/UUID/Types/Internal/Builder.o )
unused rules: 3
shift/reduce conflicts:  138
reduce/reduce conflicts: 218
[ 5 of 21] Compiling Data.Attoparsec.Text.Buffer ( Data/Attoparsec/Text/Buffer.hs, dist/build/Data/Attoparsec/Text/Buffer.o )
Building library for language-javascript-0.6.0.11..
[2 of 3] Compiling Data.UUID.Types.Internal ( Data/UUID/Types/Internal.hs, dist/build/Data/UUID/Types/Internal.o )
[ 1 of 12] Compiling Language.JavaScript.Parser.SrcLocation ( src/Language/JavaScript/Parser/SrcLocation.hs, dist/build/Language/JavaScript/Parser/SrcLocation.o )
[ 6 of 21] Compiling Data.Attoparsec.Internal.Types ( Data/Attoparsec/Internal/Types.hs, dist/build/Data/Attoparsec/Internal/Types.o )
[ 7 of 21] Compiling Text.Blaze.Html4.FrameSet.Attributes ( src/Text/Blaze/Html4/FrameSet/Attributes.hs, dist/build/Text/Blaze/Html4/FrameSet/Attributes.o )
[ 2 of 12] Compiling Language.JavaScript.Parser.Token ( src/Language/JavaScript/Parser/Token.hs, dist/build/Language/JavaScript/Parser/Token.o )
[ 7 of 21] Compiling Data.Attoparsec.Internal ( Data/Attoparsec/Internal.hs, dist/build/Data/Attoparsec/Internal.o )
[ 8 of 21] Compiling Data.Attoparsec.Text.FastSet ( Data/Attoparsec/Text/FastSet.hs, dist/build/Data/Attoparsec/Text/FastSet.o )
[ 8 of 21] Compiling Text.Blaze.Html4.Strict ( src/Text/Blaze/Html4/Strict.hs, dist/build/Text/Blaze/Html4/Strict.o )
[ 9 of 21] Compiling Data.Attoparsec.Types ( Data/Attoparsec/Types.hs, dist/build/Data/Attoparsec/Types.o )
[10 of 21] Compiling Data.Attoparsec.Zepto ( Data/Attoparsec/Zepto.hs, dist/build/Data/Attoparsec/Zepto.o )
[3 of 3] Compiling Data.UUID.Types  ( Data/UUID/Types.hs, dist/build/Data/UUID/Types.o )
[1 of 3] Compiling Data.UUID.Types.Internal.Builder ( Data/UUID/Types/Internal/Builder.hs, dist/build/Data/UUID/Types/Internal/Builder.p_o )
[11 of 21] Compiling Data.Attoparsec.Combinator ( Data/Attoparsec/Combinator.hs, dist/build/Data/Attoparsec/Combinator.o )
[ 9 of 21] Compiling Text.Blaze.Html4.Strict.Attributes ( src/Text/Blaze/Html4/Strict/Attributes.hs, dist/build/Text/Blaze/Html4/Strict/Attributes.o )
[2 of 3] Compiling Data.UUID.Types.Internal ( Data/UUID/Types/Internal.hs, dist/build/Data/UUID/Types/Internal.p_o )
[12 of 21] Compiling Data.Attoparsec.Text.Internal ( Data/Attoparsec/Text/Internal.hs, dist/build/Data/Attoparsec/Text/Internal.o )
[10 of 21] Compiling Text.Blaze.Html4.Transitional ( src/Text/Blaze/Html4/Transitional.hs, dist/build/Text/Blaze/Html4/Transitional.o )
[11 of 21] Compiling Text.Blaze.Html4.Transitional.Attributes ( src/Text/Blaze/Html4/Transitional/Attributes.hs, dist/build/Text/Blaze/Html4/Transitional/Attributes.o )
[3 of 3] Compiling Data.UUID.Types  ( Data/UUID/Types.hs, dist/build/Data/UUID/Types.p_o )
[12 of 21] Compiling Text.Blaze.Html5 ( src/Text/Blaze/Html5.hs, dist/build/Text/Blaze/Html5.o )
Preprocessing test suite 'testuuid' for uuid-types-1.0.3..
Building test suite 'testuuid' for uuid-types-1.0.3..
[1 of 1] Compiling Main             ( tests/TestUUID.hs, dist/build/testuuid/testuuid-tmp/Main.o )
[13 of 21] Compiling Data.Attoparsec.Text ( Data/Attoparsec/Text.hs, dist/build/Data/Attoparsec/Text.o )
Linking dist/build/testuuid/testuuid ...
[13 of 21] Compiling Text.Blaze.Html5.Attributes ( src/Text/Blaze/Html5/Attributes.hs, dist/build/Text/Blaze/Html5/Attributes.o )
[ 3 of 12] Compiling Language.JavaScript.Parser.ParserMonad ( src/Language/JavaScript/Parser/ParserMonad.hs, dist/build/Language/JavaScript/Parser/ParserMonad.o )
[ 4 of 12] Compiling Language.JavaScript.Parser.LexerUtils ( src/Language/JavaScript/Parser/LexerUtils.hs, dist/build/Language/JavaScript/Parser/LexerUtils.o )
[ 5 of 12] Compiling Language.JavaScript.Parser.Lexer ( dist/build/Language/JavaScript/Parser/Lexer.hs, dist/build/Language/JavaScript/Parser/Lexer.o )

src/Language/JavaScript/Parser/Lexer.x:588:19: warning: [-Wunused-matches]
    Defined but not used: ‘ap’
    |
588 | -- Syntax
    |                   ^^

templates/wrappers.hs:9:1: warning: [-Wunused-imports]
    The qualified import of ‘Control.Monad’ is redundant
      except perhaps to import instances from ‘Control.Monad’
    To import instances alone, use: import Control.Monad()
[14 of 21] Compiling Text.Blaze.XHtml1.FrameSet ( src/Text/Blaze/XHtml1/FrameSet.hs, dist/build/Text/Blaze/XHtml1/FrameSet.o )
running tests
Running 1 test suites...
Test suite testuuid: RUNNING...
Test suite testuuid: PASS
Test suite logged to: dist/test/uuid-types-1.0.3-testuuid.log
1 of 1 test suites (1 of 1 test cases) passed.
haddockPhase
Preprocessing library for uuid-types-1.0.3..
Running Haddock on library for uuid-types-1.0.3..
Warning: --source-* options are ignored when --hyperlinked-source is enabled.
Haddock coverage:
 100% ( 16 / 16) in 'Data.UUID.Types'
Documentation created: dist/doc/html/uuid-types/index.html,
dist/doc/html/uuid-types/uuid-types.txt
Preprocessing test suite 'testuuid' for uuid-types-1.0.3..
installing
Installing library in /nix/store/7c58j9z4a3pklg0ckrx6xpxcxz4r8fj7-uuid-types-1.0.3/lib/ghc-8.4.4/x86_64-linux-ghc-8.4.4/uuid-types-1.0.3-9bh38WmOJakK4m0UHgmZ5K
[15 of 21] Compiling Text.Blaze.XHtml1.FrameSet.Attributes ( src/Text/Blaze/XHtml1/FrameSet/Attributes.hs, dist/build/Text/Blaze/XHtml1/FrameSet/Attributes.o )
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7c58j9z4a3pklg0ckrx6xpxcxz4r8fj7-uuid-types-1.0.3
shrinking /nix/store/7c58j9z4a3pklg0ckrx6xpxcxz4r8fj7-uuid-types-1.0.3/lib/ghc-8.4.4/x86_64-linux-ghc-8.4.4/uuid-types-1.0.3-9bh38WmOJakK4m0UHgmZ5K/HSuuid-types-1.0.3-9bh38WmOJakK4m0UHgmZ5K.o
wrong ELF type
shrinking /nix/store/7c58j9z4a3pklg0ckrx6xpxcxz4r8fj7-uuid-types-1.0.3/lib/ghc-8.4.4/x86_64-linux-ghc-8.4.4/libHSuuid-types-1.0.3-9bh38WmOJakK4m0UHgmZ5K-ghc8.4.4.so
strip is /nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7c58j9z4a3pklg0ckrx6xpxcxz4r8fj7-uuid-types-1.0.3/lib
patching script interpreter paths in /nix/store/7c58j9z4a3pklg0ckrx6xpxcxz4r8fj7-uuid-types-1.0.3
checking for references to /build/ in /nix/store/7c58j9z4a3pklg0ckrx6xpxcxz4r8fj7-uuid-types-1.0.3...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/9qz0wzsbxz36cz6h0xc4rsh7pwfs0db7-uuid-types-1.0.3-doc
strip is /nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/strip
patching script interpreter paths in /nix/store/9qz0wzsbxz36cz6h0xc4rsh7pwfs0db7-uuid-types-1.0.3-doc
checking for references to /build/ in /nix/store/9qz0wzsbxz36cz6h0xc4rsh7pwfs0db7-uuid-types-1.0.3-doc...
[ 6 of 12] Compiling Language.JavaScript.Parser.ParseError ( src/Language/JavaScript/Parser/ParseError.hs, dist/build/Language/JavaScript/Parser/ParseError.o )
building '/nix/store/kl4ax0fhv2ks22kzrz97ilaci7fngqfc-system-fileio-0.3.16.4.drv'...
[ 7 of 12] Compiling Language.JavaScript.Parser.AST ( src/Language/JavaScript/Parser/AST.hs, dist/build/Language/JavaScript/Parser/AST.o )
[16 of 21] Compiling Text.Blaze.XHtml1.Strict ( src/Text/Blaze/XHtml1/Strict.hs, dist/build/Text/Blaze/XHtml1/Strict.o )
[17 of 21] Compiling Text.Blaze.XHtml1.Strict.Attributes ( src/Text/Blaze/XHtml1/Strict/Attributes.hs, dist/build/Text/Blaze/XHtml1/Strict/Attributes.o )
[18 of 21] Compiling Text.Blaze.XHtml1.Transitional ( src/Text/Blaze/XHtml1/Transitional.hs, dist/build/Text/Blaze/XHtml1/Transitional.o )
setupCompilerEnvironmentPhase
Build with /nix/store/b8q195rgx1ismcq7nk4jqamv5n8i8zfn-ghc-8.4.4.
unpacking sources
unpacking source archive /nix/store/zhrgnzfxasdqg4mdi0ba2a57df1i5gbf-system-fileio-0.3.16.4.tar.gz
source root is system-fileio-0.3.16.4
setting SOURCE_DATE_EPOCH to timestamp 1536134754 of file system-fileio-0.3.16.4/ChangeLog.md
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
[19 of 21] Compiling Text.Blaze.XHtml1.Transitional.Attributes ( src/Text/Blaze/XHtml1/Transitional/Attributes.hs, dist/build/Text/Blaze/XHtml1/Transitional/Attributes.o )
[20 of 21] Compiling Text.Blaze.XHtml5 ( src/Text/Blaze/XHtml5.hs, dist/build/Text/Blaze/XHtml5.o )
[21 of 21] Compiling Text.Blaze.XHtml5.Attributes ( src/Text/Blaze/XHtml5/Attributes.hs, dist/build/Text/Blaze/XHtml5/Attributes.o )
[14 of 21] Compiling Data.Attoparsec.Text.Lazy ( Data/Attoparsec/Text/Lazy.hs, dist/build/Data/Attoparsec/Text/Lazy.o )
[15 of 21] Compiling Data.Attoparsec.ByteString.Internal ( Data/Attoparsec/ByteString/Internal.hs, dist/build/Data/Attoparsec/ByteString/Internal.o )
configuring
configureFlags: --verbose --prefix=/nix/store/vx2f1whnpdf9p4kl5x0yc724fx8qhm51-system-fileio-0.3.16.4 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/glc35wh6rcm96ny27vgyinb107d986f2-system-fileio-0.3.16.4-doc/share/doc/system-fileio-0.3.16.4 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/k0y9nrym785l61pjw0lp0qk90v2nbpqs-ncurses-6.1-20190112/lib --extra-lib-dirs=/nix/store/7mrq5v4nnqfkv1ka7a0kdw9mzvqs5w3c-gmp-6.1.2/lib
Using Parsec parser
Configuring system-fileio-0.3.16.4...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:958:20 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:462:12 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.2.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.2.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.2.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.2.0.1:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
chell ==0.4.*

builder for '/nix/store/kl4ax0fhv2ks22kzrz97ilaci7fngqfc-system-fileio-0.3.16.4.drv' failed with exit code 1
building '/nix/store/10inl751q0h88807zj8q182g2f0kqg1n-quickcheck-instances-0.3.19.drv'...
cannot build derivation '/nix/store/cg1vc30mrw4kjvhdvm8r6xrrh18zs6n4-shelly-1.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/56dgrg76kwgrppdpkk1nw4ailjzz6cjq-fsnotify-0.3.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/12347msq73yg2ljnv0vxzfii3f7cqbk5-purescript-0.12.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/12347msq73yg2ljnv0vxzfii3f7cqbk5-purescript-0.12.3.drv' failed
```
