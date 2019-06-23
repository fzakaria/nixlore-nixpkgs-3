From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack2nix build broken
Date: Sun, 23 Jun 2019 22:36:42 +0000
Message-ID: <63691.c504793762@nixpkgs.nixlore.dev>
In-Reply-To: <63691@nixpkgs.nixlore.dev>
References: <63691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63691#issuecomment-504793762
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Always include the full logs when reporting something. In this case the actual error is burried in the middle, here are the full logs:
```
building '/nix/store/szlagm7mcld43skv1f69v0jziw8mdz9p-stack2nix-0.2.3.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/8b732fcj71j3mxp99g8104q9r88m5can-ghc-8.6.5.
unpacking sources
unpacking source archive /nix/store/nh79f42cqn1vl1876mpqbg5f72k09svg-stack2nix-0.2.3.tar.gz
source root is stack2nix-0.2.3
setting SOURCE_DATE_EPOCH to timestamp 1556506898 of file stack2nix-0.2.3/stack2nix.cabal
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/ixdsh915j9qbvw38hzznw0l2pvd5lpb0-stack2nix-0.2.3 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j4 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/wl1xil3z3x06pi5xc3r29vzgbfvf5ckj-ncurses-6.1-20190112/lib --extra-lib-dirs=/nix/store/0f1dhbhnxmm6yc2msmxy7bwsyq6xcvvb-libffi-3.2.1/lib --extra-lib-dirs=/nix/store/wdqvks4hvnvrx842rwv4sagx55smy5n1-gmp-6.1.2/lib
Using Parsec parser
Configuring stack2nix-0.2.3...
Dependency Cabal >=2.0.0.2 && <2.5: using Cabal-2.4.0.1
Dependency SafeSemaphore >=0.10.1 && <0.11: using SafeSemaphore-0.10.1
Dependency async >=2.1.1.1 && <2.3: using async-2.2.2
Dependency base >=4.9 && <4.13: using base-4.12.0.0
Dependency bytestring -any: using bytestring-0.10.8.2
Dependency cabal2nix >=2.10: using cabal2nix-2.14.4
Dependency containers >=0.5.7.1 && <0.7: using containers-0.6.0.1
Dependency directory ==1.3.*: using directory-1.3.3.0
Dependency distribution-nixpkgs >=1.1 && <1.3: using distribution-nixpkgs-1.2
Dependency filepath >=1.4.1.1 && <1.5: using filepath-1.4.2.1
Dependency hackage-db -any: using hackage-db-2.0.1
Dependency language-nix -any: using language-nix-2.1.0.1
Dependency lens -any: using lens-4.17.1
Dependency optparse-applicative >=0.13.2 && <0.15: using
optparse-applicative-0.14.3.0
Dependency path -any: using path-0.6.1
Dependency pretty -any: using pretty-1.1.3.6
Dependency process >=1.4.3 && <1.7: using process-1.6.5.0
Dependency regex-pcre >=0.94.4 && <0.95: using regex-pcre-0.94.4
Dependency stack >=1.9: using stack-2.1.1.1
Dependency temporary >=1.2.0.4 && <1.4: using temporary-1.3
Dependency text >=1.2.2.1 && <1.3: using text-1.2.3.1
Dependency time -any: using time-1.8.0.2
Dependency Cabal -any: using Cabal-2.4.0.1
Dependency base -any: using base-4.12.0.0
Dependency optparse-applicative -any: using optparse-applicative-0.14.3.0
Dependency stack2nix -any: using stack2nix-0.2.3
Dependency time -any: using time-1.8.0.2
Dependency base ==4.*: using base-4.12.0.0
Dependency hspec -any: using hspec-2.6.1
Dependency stack2nix -any: using stack2nix-0.2.3
Source component graph:
    component lib
    component exe:stack2nix dependency lib
    component test:test dependency lib
Configured component graph:
    component stack2nix-0.2.3-3L3LpbM222QDKbB6HVC1q4
        include Cabal-2.4.0.1
        include SafeSemaphore-0.10.1-KokTJqBKKxl33yl20Ji4a
        include async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
        include base-4.12.0.0
        include bytestring-0.10.8.2
        include cabal2nix-2.14.4-44T1cm8MgphGEsqEZ0uHc7
        include containers-0.6.0.1
        include directory-1.3.3.0
        include distribution-nixpkgs-1.2-5JWE7KUvdws75R68mEEQZ6
        include filepath-1.4.2.1
        include hackage-db-2.0.1-8oJhnCsTfnIALvibNV7UDY
        include language-nix-2.1.0.1-2xPQUtV2BmzElDgwYQENl7
        include lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm
        include optparse-applicative-0.14.3.0-DPUC5foCXxdFasYzDNFLT4
        include path-0.6.1-KMuBF9yvIuTDKEVtCuM0rj
        include pretty-1.1.3.6
        include process-1.6.5.0
        include regex-pcre-0.94.4-7Ux5hIaDPUiEPcdothI0zK
        include stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx
        include temporary-1.3-8igR80UD6uc39EgXnCyPGP
        include text-1.2.3.1
        include time-1.8.0.2
    component stack2nix-0.2.3-GCWdUhjXiKb7k0GyIxUcpH-stack2nix
        include Cabal-2.4.0.1
        include base-4.12.0.0
        include optparse-applicative-0.14.3.0-DPUC5foCXxdFasYzDNFLT4
        include stack2nix-0.2.3-3L3LpbM222QDKbB6HVC1q4
        include time-1.8.0.2
    component stack2nix-0.2.3-D4R9lGCCoxYHp0DzZbl736-test
        include base-4.12.0.0
        include hspec-2.6.1-GVambyVK9HEDjip3jVYY5y
        include stack2nix-0.2.3-3L3LpbM222QDKbB6HVC1q4
Linked component graph:
    unit stack2nix-0.2.3-3L3LpbM222QDKbB6HVC1q4
        include Cabal-2.4.0.1
        include SafeSemaphore-0.10.1-KokTJqBKKxl33yl20Ji4a
        include async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
        include base-4.12.0.0
        include bytestring-0.10.8.2
        include cabal2nix-2.14.4-44T1cm8MgphGEsqEZ0uHc7
        include containers-0.6.0.1
        include directory-1.3.3.0
        include distribution-nixpkgs-1.2-5JWE7KUvdws75R68mEEQZ6
        include filepath-1.4.2.1
        include hackage-db-2.0.1-8oJhnCsTfnIALvibNV7UDY
        include language-nix-2.1.0.1-2xPQUtV2BmzElDgwYQENl7
        include lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm
        include optparse-applicative-0.14.3.0-DPUC5foCXxdFasYzDNFLT4
        include path-0.6.1-KMuBF9yvIuTDKEVtCuM0rj
        include pretty-1.1.3.6
        include process-1.6.5.0
        include regex-pcre-0.94.4-7Ux5hIaDPUiEPcdothI0zK
        include stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx
        include temporary-1.3-8igR80UD6uc39EgXnCyPGP
        include text-1.2.3.1
        include time-1.8.0.2
        Stack2nix=stack2nix-0.2.3-3L3LpbM222QDKbB6HVC1q4:Stack2nix,Stack2nix.PP=stack2nix-0.2.3-3L3LpbM222QDKbB6HVC1q4:Stack2nix.PP,Stack2nix.Render=stack2nix-0.2.3-3L3LpbM222QDKbB6HVC1q4:Stack2nix.Render,Stack2nix.Types=stack2nix-0.2.3-3L3LpbM222QDKbB6HVC1q4:Stack2nix.Types,Stack2nix.Util=stack2nix-0.2.3-3L3LpbM222QDKbB6HVC1q4:Stack2nix.Util
    unit stack2nix-0.2.3-GCWdUhjXiKb7k0GyIxUcpH-stack2nix
        include Cabal-2.4.0.1
        include base-4.12.0.0
        include optparse-applicative-0.14.3.0-DPUC5foCXxdFasYzDNFLT4
        include stack2nix-0.2.3-3L3LpbM222QDKbB6HVC1q4
        include time-1.8.0.2
    unit stack2nix-0.2.3-D4R9lGCCoxYHp0DzZbl736-test
        include base-4.12.0.0
        include hspec-2.6.1-GVambyVK9HEDjip3jVYY5y
        include stack2nix-0.2.3-3L3LpbM222QDKbB6HVC1q4
Ready component graph:
    definite stack2nix-0.2.3-3L3LpbM222QDKbB6HVC1q4
        depends Cabal-2.4.0.1
        depends SafeSemaphore-0.10.1-KokTJqBKKxl33yl20Ji4a
        depends async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
        depends base-4.12.0.0
        depends bytestring-0.10.8.2
        depends cabal2nix-2.14.4-44T1cm8MgphGEsqEZ0uHc7
        depends containers-0.6.0.1
        depends directory-1.3.3.0
        depends distribution-nixpkgs-1.2-5JWE7KUvdws75R68mEEQZ6
        depends filepath-1.4.2.1
        depends hackage-db-2.0.1-8oJhnCsTfnIALvibNV7UDY
        depends language-nix-2.1.0.1-2xPQUtV2BmzElDgwYQENl7
        depends lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm
        depends optparse-applicative-0.14.3.0-DPUC5foCXxdFasYzDNFLT4
        depends path-0.6.1-KMuBF9yvIuTDKEVtCuM0rj
        depends pretty-1.1.3.6
        depends process-1.6.5.0
        depends regex-pcre-0.94.4-7Ux5hIaDPUiEPcdothI0zK
        depends stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx
        depends temporary-1.3-8igR80UD6uc39EgXnCyPGP
        depends text-1.2.3.1
        depends time-1.8.0.2
    definite stack2nix-0.2.3-D4R9lGCCoxYHp0DzZbl736-test
        depends base-4.12.0.0
        depends hspec-2.6.1-GVambyVK9HEDjip3jVYY5y
        depends stack2nix-0.2.3-3L3LpbM222QDKbB6HVC1q4
    definite stack2nix-0.2.3-GCWdUhjXiKb7k0GyIxUcpH-stack2nix
        depends Cabal-2.4.0.1
        depends base-4.12.0.0
        depends optparse-applicative-0.14.3.0-DPUC5foCXxdFasYzDNFLT4
        depends stack2nix-0.2.3-3L3LpbM222QDKbB6HVC1q4
        depends time-1.8.0.2
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires Glob-0.9.3-9B6oXg2vpb42MU1eElT1lC
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires Glob-0.9.3-KHBn3YwCApoLGnaJM34ACd
      package yaml (yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package rio-prettyprint (rio-prettyprint-0.1.0.0-AoqyxOUMRwREaMSRQ12KDD) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package persistent-template (persistent-template-2.5.4-2y3f4lHyNvT4E2Gu6rECLE) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package persistent-sqlite (persistent-sqlite-2.9.3-7jUIePpfAi8H2TFCwHp6pI) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package persistent (persistent-2.9.2-DfOc6D8a3qUGfvG0iMm5xR) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package path (path-0.6.1-KMuBF9yvIuTDKEVtCuM0rj) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package mustache (mustache-2.3.0-KTIBD7PQEOQErdplpVlnSR) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package http-conduit (http-conduit-2.3.7.1-JkdAE93YH4oCT3sJq7ZLpQ) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package aeson-compat (aeson-compat-0.3.9-JgHkZFFdsefEo0fRE1BENJ) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package yaml (yaml-0.11.0.0-2n17LtaVUMc9gdGvw4uDoZ) requires aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf
      package hackage-db (hackage-db-2.0.1-8oJhnCsTfnIALvibNV7UDY) requires aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf
      package distribution-nixpkgs (distribution-nixpkgs-1.2-5JWE7KUvdws75R68mEEQZ6) requires aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf
      package cabal2nix (cabal2nix-2.14.4-44T1cm8MgphGEsqEZ0uHc7) requires aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf
      package hspec-core (hspec-core-2.6.1-LWtxMGlQn3m9NmjvtHdBIb) requires ansi-terminal-0.8.2-3u77sgUYOmx5VpFzqliI58
      package ansi-wl-pprint (ansi-wl-pprint-0.6.8.2-FavuR50rvZs3UXCXkBzL8N) requires ansi-terminal-0.8.2-3u77sgUYOmx5VpFzqliI58
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires ansi-terminal-0.9.1-KAtSkkD7GHFKoP9eT8kWXE
      package rio-prettyprint (rio-prettyprint-0.1.0.0-AoqyxOUMRwREaMSRQ12KDD) requires ansi-terminal-0.9.1-KAtSkkD7GHFKoP9eT8kWXE
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires ansi-terminal-0.9.1-KAtSkkD7GHFKoP9eT8kWXE
      package ansi-wl-pprint (ansi-wl-pprint-0.6.8.2-6dgqo8LvAqzBJCfQ5Iv8Cq) requires ansi-terminal-0.9.1-KAtSkkD7GHFKoP9eT8kWXE
      package optparse-applicative (optparse-applicative-0.14.3.0-I3AKLiM4rJBI7tDZELNXQL) requires ansi-wl-pprint-0.6.8.2-6dgqo8LvAqzBJCfQ5Iv8Cq
      package optparse-applicative (optparse-applicative-0.14.3.0-DPUC5foCXxdFasYzDNFLT4) requires ansi-wl-pprint-0.6.8.2-FavuR50rvZs3UXCXkBzL8N
      package cabal2nix (cabal2nix-2.14.4-44T1cm8MgphGEsqEZ0uHc7) requires ansi-wl-pprint-0.6.8.2-FavuR50rvZs3UXCXkBzL8N
      package x509-validation (x509-validation-1.6.11-C9T3eS55ZR2ERVM6vfwc7C) requires asn1-encoding-0.9.5-6rF7ENdNi8sEfwiD5bAdQ1
      package x509-store (x509-store-1.6.7-KXSG0KUjyVg6yR4pxD6Eq7) requires asn1-encoding-0.9.5-6rF7ENdNi8sEfwiD5bAdQ1
      package x509 (x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM) requires asn1-encoding-0.9.5-6rF7ENdNi8sEfwiD5bAdQ1
      package tls (tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF) requires asn1-encoding-0.9.5-6rF7ENdNi8sEfwiD5bAdQ1
      package asn1-parse (asn1-parse-0.9.4-BqevSodunVYC4uhRswg9Rz) requires asn1-encoding-0.9.5-6rF7ENdNi8sEfwiD5bAdQ1
      package x509-validation (x509-validation-1.6.11-5FbJIsB5wW7JY1wyVVOf8z) requires asn1-encoding-0.9.5-FhiKuS3iu6ZFi2XLQhRJFU
      package x509-store (x509-store-1.6.7-KBi3LpzaV5M3ZTlotzeBEs) requires asn1-encoding-0.9.5-FhiKuS3iu6ZFi2XLQhRJFU
      package x509 (x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz) requires asn1-encoding-0.9.5-FhiKuS3iu6ZFi2XLQhRJFU
      package tls (tls-1.4.1-BCdgi0Bvl1zLSyHa7GI4Ot) requires asn1-encoding-0.9.5-FhiKuS3iu6ZFi2XLQhRJFU
      package asn1-parse (asn1-parse-0.9.4-KnvLTdYww4b6UIre8En9xO) requires asn1-encoding-0.9.5-FhiKuS3iu6ZFi2XLQhRJFU
      package x509 (x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM) requires asn1-parse-0.9.4-BqevSodunVYC4uhRswg9Rz
      package x509 (x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz) requires asn1-parse-0.9.4-KnvLTdYww4b6UIre8En9xO
      package x509-validation (x509-validation-1.6.11-C9T3eS55ZR2ERVM6vfwc7C) requires asn1-types-0.3.2-6r3dY98aBFNHgLTkqVMNe3
      package x509-store (x509-store-1.6.7-KXSG0KUjyVg6yR4pxD6Eq7) requires asn1-types-0.3.2-6r3dY98aBFNHgLTkqVMNe3
      package x509 (x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM) requires asn1-types-0.3.2-6r3dY98aBFNHgLTkqVMNe3
      package tls (tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF) requires asn1-types-0.3.2-6r3dY98aBFNHgLTkqVMNe3
      package asn1-parse (asn1-parse-0.9.4-BqevSodunVYC4uhRswg9Rz) requires asn1-types-0.3.2-6r3dY98aBFNHgLTkqVMNe3
      package asn1-encoding (asn1-encoding-0.9.5-6rF7ENdNi8sEfwiD5bAdQ1) requires asn1-types-0.3.2-6r3dY98aBFNHgLTkqVMNe3
      package x509-validation (x509-validation-1.6.11-5FbJIsB5wW7JY1wyVVOf8z) requires asn1-types-0.3.2-K2VbQ7S5TAtHguRfOLkdnC
      package x509-store (x509-store-1.6.7-KBi3LpzaV5M3ZTlotzeBEs) requires asn1-types-0.3.2-K2VbQ7S5TAtHguRfOLkdnC
      package x509 (x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz) requires asn1-types-0.3.2-K2VbQ7S5TAtHguRfOLkdnC
      package tls (tls-1.4.1-BCdgi0Bvl1zLSyHa7GI4Ot) requires asn1-types-0.3.2-K2VbQ7S5TAtHguRfOLkdnC
      package asn1-parse (asn1-parse-0.9.4-KnvLTdYww4b6UIre8En9xO) requires asn1-types-0.3.2-K2VbQ7S5TAtHguRfOLkdnC
      package asn1-encoding (asn1-encoding-0.9.5-FhiKuS3iu6ZFi2XLQhRJFU) requires asn1-types-0.3.2-K2VbQ7S5TAtHguRfOLkdnC
      package unliftio (unliftio-0.2.11-KZuYB3HdwSzKAMrXNAcClL) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package typed-process (typed-process-0.2.4.1-GFqYdzQJbQfLtZHOy8iZmG) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package tls (tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package streaming-commons (streaming-commons-0.2.1.1-FUfm16HToL7HbSEezaYAZR) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package stack2nix (stack2nix-0.2.3) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package shelly (shelly-1.8.0-5aEQu4p06l61onT762tUkA) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package lifted-async (lifted-async-0.10.0.4-7PW7bGSabajGFkGtwgAKZn) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package hinotify (hinotify-0.4-3aAqEAPiMEL9x0CNzp4pFr) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package fsnotify (fsnotify-0.3.0.1-8yz5QH2mmbv9Ex2Oik60LJ) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package conduit-extra (conduit-extra-1.3.2-IHdnuMmmneLFIVctPRcYx3) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package tls (tls-1.4.1-BCdgi0Bvl1zLSyHa7GI4Ot) requires async-2.2.2-JWBWwFBLZrE9yu7zvUgEG6
      package streaming-commons (streaming-commons-0.2.1.1-FlRdlPJlGNSJbyTzpNvhul) requires async-2.2.2-JWBWwFBLZrE9yu7zvUgEG6
      package yaml (yaml-0.11.0.0-2n17LtaVUMc9gdGvw4uDoZ) requires attoparsec-0.13.2.2-8UxMlIZvemBLq9ccumkTX9
      package aeson (aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf) requires attoparsec-0.13.2.2-8UxMlIZvemBLq9ccumkTX9
      package yaml (yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp) requires attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s
      package persistent (persistent-2.9.2-DfOc6D8a3qUGfvG0iMm5xR) requires attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s
      package http-conduit (http-conduit-2.3.7.1-JkdAE93YH4oCT3sJq7ZLpQ) requires attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s
      package http-api-data (http-api-data-0.4-31MrWM4bIQf7K9xPQI2zhN) requires attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s
      package conduit-extra (conduit-extra-1.3.2-IHdnuMmmneLFIVctPRcYx3) requires attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s
      package attoparsec-iso8601 (attoparsec-iso8601-1.0.1.0-590pvMCKVJVIGzFbckNDZr) requires attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s
      package aeson-compat (aeson-compat-0.3.9-JgHkZFFdsefEo0fRE1BENJ) requires attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s
      package aeson (aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8) requires attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s
      package transformers-base (transformers-base-0.4.5.2-8wHzy5veA2O9Twdm89Cj57) requires base-orphans-0.8.1-6quY3gsGrpA6Qv1S1Nbo5w
      package semigroupoids (semigroupoids-5.3.2-HSx6XNjV25bDULaUfN7exa) requires base-orphans-0.8.1-6quY3gsGrpA6Qv1S1Nbo5w
      package profunctors (profunctors-5.3-5BlpiLnFAtMBqupQd8m1Pz) requires base-orphans-0.8.1-6quY3gsGrpA6Qv1S1Nbo5w
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires base-orphans-0.8.1-6quY3gsGrpA6Qv1S1Nbo5w
      package distributive (distributive-0.6-5VT9gEuIMIWIWZP0bQyBqr) requires base-orphans-0.8.1-6quY3gsGrpA6Qv1S1Nbo5w
      package bifunctors (bifunctors-5.5.4-KF8D7y6zc7pFHG38ljhagY) requires base-orphans-0.8.1-6quY3gsGrpA6Qv1S1Nbo5w
      package transformers-base (transformers-base-0.4.5.2-BVFnqUJbpUxHBHvTUpxCkg) requires base-orphans-0.8.1-Hha8PND6AkB9DfRkdBqlbD
      package semigroupoids (semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w) requires base-orphans-0.8.1-Hha8PND6AkB9DfRkdBqlbD
      package profunctors (profunctors-5.3-I9aM6CcE8gS6mFstfozTCX) requires base-orphans-0.8.1-Hha8PND6AkB9DfRkdBqlbD
      package lens (lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm) requires base-orphans-0.8.1-Hha8PND6AkB9DfRkdBqlbD
      package distributive (distributive-0.6-1dzUQSpibNZL6JYTZvpxLZ) requires base-orphans-0.8.1-Hha8PND6AkB9DfRkdBqlbD
      package bifunctors (bifunctors-5.5.4-2Rc9QNMFQQu33fAR8LhBVW) requires base-orphans-0.8.1-Hha8PND6AkB9DfRkdBqlbD
      package semigroupoids (semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w) requires bifunctors-5.5.4-2Rc9QNMFQQu33fAR8LhBVW
      package profunctors (profunctors-5.3-I9aM6CcE8gS6mFstfozTCX) requires bifunctors-5.5.4-2Rc9QNMFQQu33fAR8LhBVW
      package lens (lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm) requires bifunctors-5.5.4-2Rc9QNMFQQu33fAR8LhBVW
      package invariant (invariant-0.5.3-MwQsGpgCfw4eXGdt9vwvR) requires bifunctors-5.5.4-2Rc9QNMFQQu33fAR8LhBVW
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires bifunctors-5.5.4-2Rc9QNMFQQu33fAR8LhBVW
      package semigroupoids (semigroupoids-5.3.2-HSx6XNjV25bDULaUfN7exa) requires bifunctors-5.5.4-KF8D7y6zc7pFHG38ljhagY
      package profunctors (profunctors-5.3-5BlpiLnFAtMBqupQd8m1Pz) requires bifunctors-5.5.4-KF8D7y6zc7pFHG38ljhagY
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires bifunctors-5.5.4-KF8D7y6zc7pFHG38ljhagY
      package either (either-5.0.1.1-EO1gNlulDn3E5hltBwW24H) requires bifunctors-5.5.4-KF8D7y6zc7pFHG38ljhagY
      package http-client (http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2) requires blaze-builder-0.4.1.0-7TKfDspDgIJ5HvxZYaJ8e4
      package blaze-markup (blaze-markup-0.8.2.2-GCGnxNVSZ4nA3JskPQoSZo) requires blaze-builder-0.4.1.0-7TKfDspDgIJ5HvxZYaJ8e4
      package blaze-html (blaze-html-0.9.1.1-1P7Qv7aIwV13KAQrL5MLmU) requires blaze-builder-0.4.1.0-7TKfDspDgIJ5HvxZYaJ8e4
      package http-client (http-client-0.5.14-7gWP5p5BhZG1oLPIG9CGyy) requires blaze-builder-0.4.1.0-J6veHQLoGyv52zteT8TW8M
      package http-types (http-types-0.12.3-F3S1KX3PiheDd1YpeZYmUv) requires case-insensitive-1.2.0.11-9CrUfvMu9rkCkmR9zDROmV
      package http-client-tls (http-client-tls-0.3.5.3-6KuZngd0RGSATaSYL48cIL) requires case-insensitive-1.2.0.11-9CrUfvMu9rkCkmR9zDROmV
      package http-client (http-client-0.5.14-7gWP5p5BhZG1oLPIG9CGyy) requires case-insensitive-1.2.0.11-9CrUfvMu9rkCkmR9zDROmV
      package megaparsec (megaparsec-7.0.5-ETyCoixwPCC3nYN4M1my4A) requires case-insensitive-1.2.0.11-BJKLggeymuoKCqf54ZNXc3
      package http-types (http-types-0.12.3-DlgZzOhnsEHBtf0dkXNcif) requires case-insensitive-1.2.0.11-BJKLggeymuoKCqf54ZNXc3
      package http-client-tls (http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje) requires case-insensitive-1.2.0.11-BJKLggeymuoKCqf54ZNXc3
      package http-client (http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2) requires case-insensitive-1.2.0.11-BJKLggeymuoKCqf54ZNXc3
      package tls (tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF) requires cereal-0.5.8.1-4dUQxCG9fm4JdeDxHMzTip
      package socks (socks-0.5.6-1UwtcojgvIDCeanJgS5u8P) requires cereal-0.5.8.1-4dUQxCG9fm4JdeDxHMzTip
      package tls (tls-1.4.1-BCdgi0Bvl1zLSyHa7GI4Ot) requires cereal-0.5.8.1-EAWZBxR0KZJEr6EaZQf4G7
      package socks (socks-0.5.6-A1Vms538D3Hi4AUrkFwwk) requires cereal-0.5.8.1-EAWZBxR0KZJEr6EaZQf4G7
      package semigroupoids (semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w) requires comonad-5.0.5-2VANgiq6UzT8iSkiGWFiKf
      package profunctors (profunctors-5.3-I9aM6CcE8gS6mFstfozTCX) requires comonad-5.0.5-2VANgiq6UzT8iSkiGWFiKf
      package lens (lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm) requires comonad-5.0.5-2VANgiq6UzT8iSkiGWFiKf
      package kan-extensions (kan-extensions-5.2-7JF22f0nb448RUmT1pK1Nz) requires comonad-5.0.5-2VANgiq6UzT8iSkiGWFiKf
      package invariant (invariant-0.5.3-MwQsGpgCfw4eXGdt9vwvR) requires comonad-5.0.5-2VANgiq6UzT8iSkiGWFiKf
      package free (free-5.1.1-5Tckud41MNe8XDqSu22Ytx) requires comonad-5.0.5-2VANgiq6UzT8iSkiGWFiKf
      package bifunctors (bifunctors-5.5.4-2Rc9QNMFQQu33fAR8LhBVW) requires comonad-5.0.5-2VANgiq6UzT8iSkiGWFiKf
      package adjunctions (adjunctions-4.4-Ji0FKHea68rTSWY5kqiS3) requires comonad-5.0.5-2VANgiq6UzT8iSkiGWFiKf
      package semigroupoids (semigroupoids-5.3.2-HSx6XNjV25bDULaUfN7exa) requires comonad-5.0.5-E5fB7LWVJyLIPJyoYNibL8
      package profunctors (profunctors-5.3-5BlpiLnFAtMBqupQd8m1Pz) requires comonad-5.0.5-E5fB7LWVJyLIPJyoYNibL8
      package bifunctors (bifunctors-5.5.4-KF8D7y6zc7pFHG38ljhagY) requires comonad-5.0.5-E5fB7LWVJyLIPJyoYNibL8
      package yaml (yaml-0.11.0.0-2n17LtaVUMc9gdGvw4uDoZ) requires conduit-1.3.1.1-3rGCLCMsV2E6XuzyM9yOlK
      package libyaml (libyaml-0.1.1.0-9699o623LZVGxuGkX2XBM) requires conduit-1.3.1.1-3rGCLCMsV2E6XuzyM9yOlK
      package yaml (yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package tar-conduit (tar-conduit-0.3.2-9daVeR4YQKsK4bhR6b8OoU) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package project-template (project-template-0.2.0.1-JxANc5jydbZ1oTneCa1VCw) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package persistent-sqlite (persistent-sqlite-2.9.3-7jUIePpfAi8H2TFCwHp6pI) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package persistent (persistent-2.9.2-DfOc6D8a3qUGfvG0iMm5xR) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package monad-logger (monad-logger-0.3.30-9RuPTmGTf2J9y5DKl0nRQH) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package libyaml (libyaml-0.1.1.0-FeYDCCP42fM3GUw78bB2TM) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package http-download (http-download-0.1.0.0-IwPoPDxLAlWGrLDZ1FWzuh) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package http-conduit (http-conduit-2.3.7.1-JkdAE93YH4oCT3sJq7ZLpQ) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package cryptonite-conduit (cryptonite-conduit-0.2.2-KasCaMVxRH83xjXNSojhRm) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package conduit-extra (conduit-extra-1.3.2-IHdnuMmmneLFIVctPRcYx3) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package http-client-tls (http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje) requires connection-0.2.8-F55dP3sRkEn4N9J3akKLyc
      package http-client-tls (http-client-tls-0.3.5.3-6KuZngd0RGSATaSYL48cIL) requires connection-0.2.8-JJLntdNVM9sGbb0XSCvX5E
      package http-client (http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2) requires cookie-0.4.4-CyNqETvsxb4F1Cs8w5xzza
      package http-api-data (http-api-data-0.4-31MrWM4bIQf7K9xPQI2zhN) requires cookie-0.4.4-CyNqETvsxb4F1Cs8w5xzza
      package http-client (http-client-0.5.14-7gWP5p5BhZG1oLPIG9CGyy) requires cookie-0.4.4-KTbZ4pmyrfKKNyh74ica7c
      package semigroupoids (semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w) requires distributive-0.6-1dzUQSpibNZL6JYTZvpxLZ
      package profunctors (profunctors-5.3-I9aM6CcE8gS6mFstfozTCX) requires distributive-0.6-1dzUQSpibNZL6JYTZvpxLZ
      package lens (lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm) requires distributive-0.6-1dzUQSpibNZL6JYTZvpxLZ
      package kan-extensions (kan-extensions-5.2-7JF22f0nb448RUmT1pK1Nz) requires distributive-0.6-1dzUQSpibNZL6JYTZvpxLZ
      package free (free-5.1.1-5Tckud41MNe8XDqSu22Ytx) requires distributive-0.6-1dzUQSpibNZL6JYTZvpxLZ
      package comonad (comonad-5.0.5-2VANgiq6UzT8iSkiGWFiKf) requires distributive-0.6-1dzUQSpibNZL6JYTZvpxLZ
      package adjunctions (adjunctions-4.4-Ji0FKHea68rTSWY5kqiS3) requires distributive-0.6-1dzUQSpibNZL6JYTZvpxLZ
      package semigroupoids (semigroupoids-5.3.2-HSx6XNjV25bDULaUfN7exa) requires distributive-0.6-5VT9gEuIMIWIWZP0bQyBqr
      package profunctors (profunctors-5.3-5BlpiLnFAtMBqupQd8m1Pz) requires distributive-0.6-5VT9gEuIMIWIWZP0bQyBqr
      package comonad (comonad-5.0.5-E5fB7LWVJyLIPJyoYNibL8) requires distributive-0.6-5VT9gEuIMIWIWZP0bQyBqr
      package temporary (temporary-1.3-HhgweCPDU5lCtM9s42siL3) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package shelly (shelly-1.8.0-5aEQu4p06l61onT762tUkA) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package safe-exceptions (safe-exceptions-0.1.7.0-HlNJEq6UXEmIku7xiUThAS) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package rio-orphans (rio-orphans-0.1.1.0-DmcUpFy3Civ6Ko1MbCziDM) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package rio (rio-0.1.9.2-7g33fssRjhAIiarMLHKDnf) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package retry (retry-0.7.7.0-2TBq3yeQo6s64TS0Fbbjhd) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package resourcet (resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package path-io (path-io-1.4.2-K9POV9564Hd17ErG4UK71Z) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package path (path-0.6.1-KMuBF9yvIuTDKEVtCuM0rj) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package monad-logger (monad-logger-0.3.30-9RuPTmGTf2J9y5DKl0nRQH) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package http-download (http-download-0.1.0.0-IwPoPDxLAlWGrLDZ1FWzuh) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package http-client-tls (http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package http-client (http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package cryptonite-conduit (cryptonite-conduit-0.2.2-KasCaMVxRH83xjXNSojhRm) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package conduit (conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package aeson-compat (aeson-compat-0.3.9-JgHkZFFdsefEo0fRE1BENJ) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package temporary (temporary-1.3-8igR80UD6uc39EgXnCyPGP) requires exceptions-0.10.2-CMeOYMNNxc1zrJBrMlvso
      package resourcet (resourcet-1.2.2-8m0zUg6ssil9RccTo03pbl) requires exceptions-0.10.2-CMeOYMNNxc1zrJBrMlvso
      package lens (lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm) requires exceptions-0.10.2-CMeOYMNNxc1zrJBrMlvso
      package http-client-tls (http-client-tls-0.3.5.3-6KuZngd0RGSATaSYL48cIL) requires exceptions-0.10.2-CMeOYMNNxc1zrJBrMlvso
      package http-client (http-client-0.5.14-7gWP5p5BhZG1oLPIG9CGyy) requires exceptions-0.10.2-CMeOYMNNxc1zrJBrMlvso
      package free (free-5.1.1-5Tckud41MNe8XDqSu22Ytx) requires exceptions-0.10.2-CMeOYMNNxc1zrJBrMlvso
      package conduit (conduit-1.3.1.1-3rGCLCMsV2E6XuzyM9yOlK) requires exceptions-0.10.2-CMeOYMNNxc1zrJBrMlvso
      package uuid-types (uuid-types-1.0.3-84NDyF3oYa96Wxm0mc0adD) requires hashable-1.2.7.0-6I2QtMiufsI9ruKWE84ksw
      package unordered-containers (unordered-containers-0.2.10.0-BNp5VEYbHwv2aIk6gYCAdA) requires hashable-1.2.7.0-6I2QtMiufsI9ruKWE84ksw
      package semigroupoids (semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w) requires hashable-1.2.7.0-6I2QtMiufsI9ruKWE84ksw
      package scientific (scientific-0.3.6.2-EhVTnGr2DBgGHIsSsisTtP) requires hashable-1.2.7.0-6I2QtMiufsI9ruKWE84ksw
      package mono-traversable (mono-traversable-1.0.11.0-3YMB0f5FlWTG0BwmdV0Sep) requires hashable-1.2.7.0-6I2QtMiufsI9ruKWE84ksw
      package lens (lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm) requires hashable-1.2.7.0-6I2QtMiufsI9ruKWE84ksw
      package case-insensitive (case-insensitive-1.2.0.11-9CrUfvMu9rkCkmR9zDROmV) requires hashable-1.2.7.0-6I2QtMiufsI9ruKWE84ksw
      package async (async-2.2.2-JWBWwFBLZrE9yu7zvUgEG6) requires hashable-1.2.7.0-6I2QtMiufsI9ruKWE84ksw
      package aeson (aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf) requires hashable-1.2.7.0-6I2QtMiufsI9ruKWE84ksw
      package uuid-types (uuid-types-1.0.3-9OjFldfyri3IZn7piix6Wa) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package unordered-containers (unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package semigroupoids (semigroupoids-5.3.2-HSx6XNjV25bDULaUfN7exa) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package scientific (scientific-0.3.6.2-FxKLIIx7ousFbiO6FrJqlS) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package rio (rio-0.1.9.2-7g33fssRjhAIiarMLHKDnf) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package resource-pool (resource-pool-0.2.3.2-CsBSuPUp5SK9nE3406pSc4) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package path (path-0.6.1-KMuBF9yvIuTDKEVtCuM0rj) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package mono-traversable (mono-traversable-1.0.11.0-9AIHXGv32kQBo0LwrhozWh) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package http-api-data (http-api-data-0.4-31MrWM4bIQf7K9xPQI2zhN) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package constraints (constraints-0.10.1-6k15XuceeDFKjkvNLJBAST) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package case-insensitive (case-insensitive-1.2.0.11-BJKLggeymuoKCqf54ZNXc3) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package async (async-2.2.2-IdVnK7c0q0R1LSBCb0pppm) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package aeson-compat (aeson-compat-0.3.9-JgHkZFFdsefEo0fRE1BENJ) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package aeson (aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package x509-validation (x509-validation-1.6.11-5FbJIsB5wW7JY1wyVVOf8z) requires hourglass-0.2.12-DT3wkJpaZn8IwNMqMuIpVl
      package x509 (x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz) requires hourglass-0.2.12-DT3wkJpaZn8IwNMqMuIpVl
      package asn1-types (asn1-types-0.3.2-K2VbQ7S5TAtHguRfOLkdnC) requires hourglass-0.2.12-DT3wkJpaZn8IwNMqMuIpVl
      package asn1-encoding (asn1-encoding-0.9.5-FhiKuS3iu6ZFi2XLQhRJFU) requires hourglass-0.2.12-DT3wkJpaZn8IwNMqMuIpVl
      package x509-validation (x509-validation-1.6.11-C9T3eS55ZR2ERVM6vfwc7C) requires hourglass-0.2.12-JZKm4VHVXd1QRQqSLuJWg
      package x509 (x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM) requires hourglass-0.2.12-JZKm4VHVXd1QRQqSLuJWg
      package asn1-types (asn1-types-0.3.2-6r3dY98aBFNHgLTkqVMNe3) requires hourglass-0.2.12-JZKm4VHVXd1QRQqSLuJWg
      package asn1-encoding (asn1-encoding-0.9.5-6rF7ENdNi8sEfwiD5bAdQ1) requires hourglass-0.2.12-JZKm4VHVXd1QRQqSLuJWg
      package cabal2nix (cabal2nix-2.14.4-44T1cm8MgphGEsqEZ0uHc7) requires hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY
      package http-client-tls (http-client-tls-0.3.5.3-6KuZngd0RGSATaSYL48cIL) requires http-client-0.5.14-7gWP5p5BhZG1oLPIG9CGyy
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires http-client-0.5.14-7gWP5p5BhZG1oLPIG9CGyy
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2
      package http-download (http-download-0.1.0.0-IwPoPDxLAlWGrLDZ1FWzuh) requires http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2
      package http-conduit (http-conduit-2.3.7.1-JkdAE93YH4oCT3sJq7ZLpQ) requires http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2
      package http-client-tls (http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje) requires http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires http-client-tls-0.3.5.3-6KuZngd0RGSATaSYL48cIL
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje
      package http-conduit (http-conduit-2.3.7.1-JkdAE93YH4oCT3sJq7ZLpQ) requires http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires http-types-0.12.3-DlgZzOhnsEHBtf0dkXNcif
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires http-types-0.12.3-DlgZzOhnsEHBtf0dkXNcif
      package http-download (http-download-0.1.0.0-IwPoPDxLAlWGrLDZ1FWzuh) requires http-types-0.12.3-DlgZzOhnsEHBtf0dkXNcif
      package http-conduit (http-conduit-2.3.7.1-JkdAE93YH4oCT3sJq7ZLpQ) requires http-types-0.12.3-DlgZzOhnsEHBtf0dkXNcif
      package http-client-tls (http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje) requires http-types-0.12.3-DlgZzOhnsEHBtf0dkXNcif
      package http-client (http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2) requires http-types-0.12.3-DlgZzOhnsEHBtf0dkXNcif
      package http-api-data (http-api-data-0.4-31MrWM4bIQf7K9xPQI2zhN) requires http-types-0.12.3-DlgZzOhnsEHBtf0dkXNcif
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires http-types-0.12.3-DlgZzOhnsEHBtf0dkXNcif
      package http-client-tls (http-client-tls-0.3.5.3-6KuZngd0RGSATaSYL48cIL) requires http-types-0.12.3-F3S1KX3PiheDd1YpeZYmUv
      package http-client (http-client-0.5.14-7gWP5p5BhZG1oLPIG9CGyy) requires http-types-0.12.3-F3S1KX3PiheDd1YpeZYmUv
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires http-types-0.12.3-F3S1KX3PiheDd1YpeZYmUv
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires infer-license-0.2.0-6Sf1KJKF8nk7HBP76TdOgB
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires infer-license-0.2.0-8DQTl7b3Ba89rOtwXlPOW4
      package yaml (yaml-0.11.0.0-2n17LtaVUMc9gdGvw4uDoZ) requires libyaml-0.1.1.0-9699o623LZVGxuGkX2XBM
      package yaml (yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp) requires libyaml-0.1.1.0-FeYDCCP42fM3GUw78bB2TM
      package conduit (conduit-1.3.1.1-3rGCLCMsV2E6XuzyM9yOlK) requires mono-traversable-1.0.11.0-3YMB0f5FlWTG0BwmdV0Sep
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires mono-traversable-1.0.11.0-9AIHXGv32kQBo0LwrhozWh
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires mono-traversable-1.0.11.0-9AIHXGv32kQBo0LwrhozWh
      package conduit (conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ) requires mono-traversable-1.0.11.0-9AIHXGv32kQBo0LwrhozWh
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires network-uri-2.6.1.0-4y0XnffJXHUCa51dRzWLd6
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires network-uri-2.6.1.0-4y0XnffJXHUCa51dRzWLd6
      package http-client-tls (http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje) requires network-uri-2.6.1.0-4y0XnffJXHUCa51dRzWLd6
      package http-client (http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2) requires network-uri-2.6.1.0-4y0XnffJXHUCa51dRzWLd6
      package hackage-security (hackage-security-0.5.3.0-1AF66SY1dV21M41oMGU626) requires network-uri-2.6.1.0-4y0XnffJXHUCa51dRzWLd6
      package http-client-tls (http-client-tls-0.3.5.3-6KuZngd0RGSATaSYL48cIL) requires network-uri-2.6.1.0-A8OLDSAIs4YFpy4ppRrA3O
      package http-client (http-client-0.5.14-7gWP5p5BhZG1oLPIG9CGyy) requires network-uri-2.6.1.0-A8OLDSAIs4YFpy4ppRrA3O
      package stack2nix (stack2nix-0.2.3) requires optparse-applicative-0.14.3.0-DPUC5foCXxdFasYzDNFLT4
      package stack2nix (stack2nix-0.2.3) requires optparse-applicative-0.14.3.0-DPUC5foCXxdFasYzDNFLT4
      package cabal2nix (cabal2nix-2.14.4-44T1cm8MgphGEsqEZ0uHc7) requires optparse-applicative-0.14.3.0-DPUC5foCXxdFasYzDNFLT4
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires optparse-applicative-0.14.3.0-I3AKLiM4rJBI7tDZELNXQL
      package x509-validation (x509-validation-1.6.11-C9T3eS55ZR2ERVM6vfwc7C) requires pem-0.2.4-4mwFXf0tjGM4N15jGd0t3q
      package x509-system (x509-system-1.6.6-D8hTxshDcMkCSca41w8G6A) requires pem-0.2.4-4mwFXf0tjGM4N15jGd0t3q
      package x509-store (x509-store-1.6.7-KXSG0KUjyVg6yR4pxD6Eq7) requires pem-0.2.4-4mwFXf0tjGM4N15jGd0t3q
      package x509 (x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM) requires pem-0.2.4-4mwFXf0tjGM4N15jGd0t3q
      package x509-validation (x509-validation-1.6.11-5FbJIsB5wW7JY1wyVVOf8z) requires pem-0.2.4-59nWA4Csi6fJhh5puwtTzT
      package x509-system (x509-system-1.6.6-IAb6Hg7dJSQ4pf0GYRBQhl) requires pem-0.2.4-59nWA4Csi6fJhh5puwtTzT
      package x509-store (x509-store-1.6.7-KBi3LpzaV5M3ZTlotzeBEs) requires pem-0.2.4-59nWA4Csi6fJhh5puwtTzT
      package x509 (x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz) requires pem-0.2.4-59nWA4Csi6fJhh5puwtTzT
      package either (either-5.0.1.1-EO1gNlulDn3E5hltBwW24H) requires profunctors-5.3-5BlpiLnFAtMBqupQd8m1Pz
      package lens (lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm) requires profunctors-5.3-I9aM6CcE8gS6mFstfozTCX
      package kan-extensions (kan-extensions-5.2-7JF22f0nb448RUmT1pK1Nz) requires profunctors-5.3-I9aM6CcE8gS6mFstfozTCX
      package invariant (invariant-0.5.3-MwQsGpgCfw4eXGdt9vwvR) requires profunctors-5.3-I9aM6CcE8gS6mFstfozTCX
      package free (free-5.1.1-5Tckud41MNe8XDqSu22Ytx) requires profunctors-5.3-I9aM6CcE8gS6mFstfozTCX
      package adjunctions (adjunctions-4.4-Ji0FKHea68rTSWY5kqiS3) requires profunctors-5.3-I9aM6CcE8gS6mFstfozTCX
      package yaml (yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package rio-orphans (rio-orphans-0.1.1.0-DmcUpFy3Civ6Ko1MbCziDM) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package project-template (project-template-0.2.0.1-JxANc5jydbZ1oTneCa1VCw) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package persistent-sqlite (persistent-sqlite-2.9.3-7jUIePpfAi8H2TFCwHp6pI) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package persistent (persistent-2.9.2-DfOc6D8a3qUGfvG0iMm5xR) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package monad-logger (monad-logger-0.3.30-9RuPTmGTf2J9y5DKl0nRQH) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package libyaml (libyaml-0.1.1.0-FeYDCCP42fM3GUw78bB2TM) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package http-conduit (http-conduit-2.3.7.1-JkdAE93YH4oCT3sJq7ZLpQ) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package cryptonite-conduit (cryptonite-conduit-0.2.2-KasCaMVxRH83xjXNSojhRm) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package conduit-extra (conduit-extra-1.3.2-IHdnuMmmneLFIVctPRcYx3) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package conduit (conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package yaml (yaml-0.11.0.0-2n17LtaVUMc9gdGvw4uDoZ) requires resourcet-1.2.2-8m0zUg6ssil9RccTo03pbl
      package libyaml (libyaml-0.1.1.0-9699o623LZVGxuGkX2XBM) requires resourcet-1.2.2-8m0zUg6ssil9RccTo03pbl
      package conduit (conduit-1.3.1.1-3rGCLCMsV2E6XuzyM9yOlK) requires resourcet-1.2.2-8m0zUg6ssil9RccTo03pbl
      package yaml (yaml-0.11.0.0-2n17LtaVUMc9gdGvw4uDoZ) requires scientific-0.3.6.2-EhVTnGr2DBgGHIsSsisTtP
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires scientific-0.3.6.2-EhVTnGr2DBgGHIsSsisTtP
      package attoparsec (attoparsec-0.13.2.2-8UxMlIZvemBLq9ccumkTX9) requires scientific-0.3.6.2-EhVTnGr2DBgGHIsSsisTtP
      package aeson (aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf) requires scientific-0.3.6.2-EhVTnGr2DBgGHIsSsisTtP
      package yaml (yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp) requires scientific-0.3.6.2-FxKLIIx7ousFbiO6FrJqlS
      package persistent (persistent-2.9.2-DfOc6D8a3qUGfvG0iMm5xR) requires scientific-0.3.6.2-FxKLIIx7ousFbiO6FrJqlS
      package mustache (mustache-2.3.0-KTIBD7PQEOQErdplpVlnSR) requires scientific-0.3.6.2-FxKLIIx7ousFbiO6FrJqlS
      package megaparsec (megaparsec-7.0.5-ETyCoixwPCC3nYN4M1my4A) requires scientific-0.3.6.2-FxKLIIx7ousFbiO6FrJqlS
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires scientific-0.3.6.2-FxKLIIx7ousFbiO6FrJqlS
      package attoparsec (attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s) requires scientific-0.3.6.2-FxKLIIx7ousFbiO6FrJqlS
      package aeson-compat (aeson-compat-0.3.9-JgHkZFFdsefEo0fRE1BENJ) requires scientific-0.3.6.2-FxKLIIx7ousFbiO6FrJqlS
      package aeson (aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8) requires scientific-0.3.6.2-FxKLIIx7ousFbiO6FrJqlS
      package lens (lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm) requires semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w
      package kan-extensions (kan-extensions-5.2-7JF22f0nb448RUmT1pK1Nz) requires semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w
      package free (free-5.1.1-5Tckud41MNe8XDqSu22Ytx) requires semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w
      package adjunctions (adjunctions-4.4-Ji0FKHea68rTSWY5kqiS3) requires semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w
      package either (either-5.0.1.1-EO1gNlulDn3E5hltBwW24H) requires semigroupoids-5.3.2-HSx6XNjV25bDULaUfN7exa
      package connection (connection-0.2.8-F55dP3sRkEn4N9J3akKLyc) requires socks-0.5.6-1UwtcojgvIDCeanJgS5u8P
      package connection (connection-0.2.8-JJLntdNVM9sGbb0XSCvX5E) requires socks-0.5.6-A1Vms538D3Hi4AUrkFwwk
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires streaming-commons-0.2.1.1-FUfm16HToL7HbSEezaYAZR
      package http-client (http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2) requires streaming-commons-0.2.1.1-FUfm16HToL7HbSEezaYAZR
      package conduit-extra (conduit-extra-1.3.2-IHdnuMmmneLFIVctPRcYx3) requires streaming-commons-0.2.1.1-FUfm16HToL7HbSEezaYAZR
      package http-client (http-client-0.5.14-7gWP5p5BhZG1oLPIG9CGyy) requires streaming-commons-0.2.1.1-FlRdlPJlGNSJbyTzpNvhul
      package stack2nix (stack2nix-0.2.3) requires temporary-1.3-8igR80UD6uc39EgXnCyPGP
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires temporary-1.3-HhgweCPDU5lCtM9s42siL3
      package path-io (path-io-1.4.2-K9POV9564Hd17ErG4UK71Z) requires temporary-1.3-HhgweCPDU5lCtM9s42siL3
      package infer-license (infer-license-0.2.0-8DQTl7b3Ba89rOtwXlPOW4) requires text-metrics-0.3.0-4tpoIqCo0xf8gtNQbTfvvC
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires text-metrics-0.3.0-HUwYzFGKiAw93F4VMXez0r
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires text-metrics-0.3.0-HUwYzFGKiAw93F4VMXez0r
      package infer-license (infer-license-0.2.0-6Sf1KJKF8nk7HBP76TdOgB) requires text-metrics-0.3.0-HUwYzFGKiAw93F4VMXez0r
      package http-client-tls (http-client-tls-0.3.5.3-6KuZngd0RGSATaSYL48cIL) requires tls-1.4.1-BCdgi0Bvl1zLSyHa7GI4Ot
      package connection (connection-0.2.8-JJLntdNVM9sGbb0XSCvX5E) requires tls-1.4.1-BCdgi0Bvl1zLSyHa7GI4Ot
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF
      package http-client-tls (http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje) requires tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF
      package connection (connection-0.2.8-F55dP3sRkEn4N9J3akKLyc) requires tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF
      package shelly (shelly-1.8.0-5aEQu4p06l61onT762tUkA) requires transformers-base-0.4.5.2-8wHzy5veA2O9Twdm89Cj57
      package rio-orphans (rio-orphans-0.1.1.0-DmcUpFy3Civ6Ko1MbCziDM) requires transformers-base-0.4.5.2-8wHzy5veA2O9Twdm89Cj57
      package resource-pool (resource-pool-0.2.3.2-CsBSuPUp5SK9nE3406pSc4) requires transformers-base-0.4.5.2-8wHzy5veA2O9Twdm89Cj57
      package monad-logger (monad-logger-0.3.30-9RuPTmGTf2J9y5DKl0nRQH) requires transformers-base-0.4.5.2-8wHzy5veA2O9Twdm89Cj57
      package monad-control (monad-control-1.0.2.3-9CFOE6RVljnDbeEHE83nVA) requires transformers-base-0.4.5.2-8wHzy5veA2O9Twdm89Cj57
      package lifted-base (lifted-base-0.2.3.12-4A40pRjowUuISG6uZfZsJU) requires transformers-base-0.4.5.2-8wHzy5veA2O9Twdm89Cj57
      package lifted-async (lifted-async-0.10.0.4-7PW7bGSabajGFkGtwgAKZn) requires transformers-base-0.4.5.2-8wHzy5veA2O9Twdm89Cj57
      package enclosed-exceptions (enclosed-exceptions-1.0.3-Bl2z69yTUt58DJ8a4V2Gfw) requires transformers-base-0.4.5.2-8wHzy5veA2O9Twdm89Cj57
      package free (free-5.1.1-5Tckud41MNe8XDqSu22Ytx) requires transformers-base-0.4.5.2-BVFnqUJbpUxHBHvTUpxCkg
      package yaml (yaml-0.11.0.0-2n17LtaVUMc9gdGvw4uDoZ) requires unordered-containers-0.2.10.0-BNp5VEYbHwv2aIk6gYCAdA
      package semigroupoids (semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w) requires unordered-containers-0.2.10.0-BNp5VEYbHwv2aIk6gYCAdA
      package mono-traversable (mono-traversable-1.0.11.0-3YMB0f5FlWTG0BwmdV0Sep) requires unordered-containers-0.2.10.0-BNp5VEYbHwv2aIk6gYCAdA
      package lens (lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm) requires unordered-containers-0.2.10.0-BNp5VEYbHwv2aIk6gYCAdA
      package invariant (invariant-0.5.3-MwQsGpgCfw4eXGdt9vwvR) requires unordered-containers-0.2.10.0-BNp5VEYbHwv2aIk6gYCAdA
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires unordered-containers-0.2.10.0-BNp5VEYbHwv2aIk6gYCAdA
      package aeson (aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf) requires unordered-containers-0.2.10.0-BNp5VEYbHwv2aIk6gYCAdA
      package yaml (yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package semigroupoids (semigroupoids-5.3.2-HSx6XNjV25bDULaUfN7exa) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package rio (rio-0.1.9.2-7g33fssRjhAIiarMLHKDnf) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package persistent-template (persistent-template-2.5.4-2y3f4lHyNvT4E2Gu6rECLE) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package persistent-sqlite (persistent-sqlite-2.9.3-7jUIePpfAi8H2TFCwHp6pI) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package persistent (persistent-2.9.2-DfOc6D8a3qUGfvG0iMm5xR) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package mustache (mustache-2.3.0-KTIBD7PQEOQErdplpVlnSR) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package mono-traversable (mono-traversable-1.0.11.0-9AIHXGv32kQBo0LwrhozWh) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package http-api-data (http-api-data-0.4-31MrWM4bIQf7K9xPQI2zhN) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package aeson-compat (aeson-compat-0.3.9-JgHkZFFdsefEo0fRE1BENJ) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package aeson (aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package aeson (aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf) requires uuid-types-1.0.3-84NDyF3oYa96Wxm0mc0adD
      package http-api-data (http-api-data-0.4-31MrWM4bIQf7K9xPQI2zhN) requires uuid-types-1.0.3-9OjFldfyri3IZn7piix6Wa
      package aeson (aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8) requires uuid-types-1.0.3-9OjFldfyri3IZn7piix6Wa
      package x509-validation (x509-validation-1.6.11-C9T3eS55ZR2ERVM6vfwc7C) requires x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM
      package x509-system (x509-system-1.6.6-D8hTxshDcMkCSca41w8G6A) requires x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM
      package x509-store (x509-store-1.6.7-KXSG0KUjyVg6yR4pxD6Eq7) requires x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM
      package tls (tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF) requires x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM
      package connection (connection-0.2.8-F55dP3sRkEn4N9J3akKLyc) requires x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM
      package x509-validation (x509-validation-1.6.11-5FbJIsB5wW7JY1wyVVOf8z) requires x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz
      package x509-system (x509-system-1.6.6-IAb6Hg7dJSQ4pf0GYRBQhl) requires x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz
      package x509-store (x509-store-1.6.7-KBi3LpzaV5M3ZTlotzeBEs) requires x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz
      package tls (tls-1.4.1-BCdgi0Bvl1zLSyHa7GI4Ot) requires x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz
      package connection (connection-0.2.8-JJLntdNVM9sGbb0XSCvX5E) requires x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz
      package x509-validation (x509-validation-1.6.11-5FbJIsB5wW7JY1wyVVOf8z) requires x509-store-1.6.7-KBi3LpzaV5M3ZTlotzeBEs
      package x509-system (x509-system-1.6.6-IAb6Hg7dJSQ4pf0GYRBQhl) requires x509-store-1.6.7-KBi3LpzaV5M3ZTlotzeBEs
      package tls (tls-1.4.1-BCdgi0Bvl1zLSyHa7GI4Ot) requires x509-store-1.6.7-KBi3LpzaV5M3ZTlotzeBEs
      package connection (connection-0.2.8-JJLntdNVM9sGbb0XSCvX5E) requires x509-store-1.6.7-KBi3LpzaV5M3ZTlotzeBEs
      package x509-validation (x509-validation-1.6.11-C9T3eS55ZR2ERVM6vfwc7C) requires x509-store-1.6.7-KXSG0KUjyVg6yR4pxD6Eq7
      package x509-system (x509-system-1.6.6-D8hTxshDcMkCSca41w8G6A) requires x509-store-1.6.7-KXSG0KUjyVg6yR4pxD6Eq7
      package tls (tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF) requires x509-store-1.6.7-KXSG0KUjyVg6yR4pxD6Eq7
      package connection (connection-0.2.8-F55dP3sRkEn4N9J3akKLyc) requires x509-store-1.6.7-KXSG0KUjyVg6yR4pxD6Eq7
      package connection (connection-0.2.8-F55dP3sRkEn4N9J3akKLyc) requires x509-system-1.6.6-D8hTxshDcMkCSca41w8G6A
      package connection (connection-0.2.8-JJLntdNVM9sGbb0XSCvX5E) requires x509-system-1.6.6-IAb6Hg7dJSQ4pf0GYRBQhl
      package tls (tls-1.4.1-BCdgi0Bvl1zLSyHa7GI4Ot) requires x509-validation-1.6.11-5FbJIsB5wW7JY1wyVVOf8z
      package connection (connection-0.2.8-JJLntdNVM9sGbb0XSCvX5E) requires x509-validation-1.6.11-5FbJIsB5wW7JY1wyVVOf8z
      package tls (tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF) requires x509-validation-1.6.11-C9T3eS55ZR2ERVM6vfwc7C
      package connection (connection-0.2.8-F55dP3sRkEn4N9J3akKLyc) requires x509-validation-1.6.11-C9T3eS55ZR2ERVM6vfwc7C
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires yaml-0.11.0.0-2n17LtaVUMc9gdGvw4uDoZ
      package cabal2nix (cabal2nix-2.14.4-44T1cm8MgphGEsqEZ0uHc7) requires yaml-0.11.0.0-2n17LtaVUMc9gdGvw4uDoZ
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp
Using Cabal-2.4.0.1 compiled by ghc-8.6
Using compiler: ghc-8.6.5
Using install prefix:
/nix/store/ixdsh915j9qbvw38hzznw0l2pvd5lpb0-stack2nix-0.2.3
Executables installed in:
/nix/store/ixdsh915j9qbvw38hzznw0l2pvd5lpb0-stack2nix-0.2.3/bin
Libraries installed in:
/nix/store/ixdsh915j9qbvw38hzznw0l2pvd5lpb0-stack2nix-0.2.3/lib/ghc-8.6.5/x86_64-linux-ghc-8.6.5/stack2nix-0.2.3-3L3LpbM222QDKbB6HVC1q4
Dynamic Libraries installed in:
/nix/store/ixdsh915j9qbvw38hzznw0l2pvd5lpb0-stack2nix-0.2.3/lib/ghc-8.6.5/x86_64-linux-ghc-8.6.5
Private executables installed in:
/nix/store/ixdsh915j9qbvw38hzznw0l2pvd5lpb0-stack2nix-0.2.3/libexec/x86_64-linux-ghc-8.6.5/stack2nix-0.2.3
Data files installed in:
/nix/store/ixdsh915j9qbvw38hzznw0l2pvd5lpb0-stack2nix-0.2.3/share/x86_64-linux-ghc-8.6.5/stack2nix-0.2.3
Documentation installed in:
/nix/store/ixdsh915j9qbvw38hzznw0l2pvd5lpb0-stack2nix-0.2.3/share/doc/x86_64-linux-ghc-8.6.5/stack2nix-0.2.3
Configuration files installed in:
/nix/store/ixdsh915j9qbvw38hzznw0l2pvd5lpb0-stack2nix-0.2.3/etc
No alex found
Using ar found on system at:
/nix/store/zizh5qzhcn4wzm06z99297ckalwrrpfk-binutils-2.31.1/bin/ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 7.4.0 given by user at:
/nix/store/7nvy9l5jcp1c6z6n96l1a5x1bwbvamqn-gcc-wrapper-7.4.0/bin/gcc
Using ghc version 8.6.5 found on system at:
/nix/store/8b732fcj71j3mxp99g8104q9r88m5can-ghc-8.6.5/bin/ghc
Using ghc-pkg version 8.6.5 found on system at:
/nix/store/8b732fcj71j3mxp99g8104q9r88m5can-ghc-8.6.5/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.22.0 found on system at:
/nix/store/8b732fcj71j3mxp99g8104q9r88m5can-ghc-8.6.5/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/8b732fcj71j3mxp99g8104q9r88m5can-ghc-8.6.5/bin/hpc
Using hsc2hs version 0.68.5 found on system at:
/nix/store/8b732fcj71j3mxp99g8104q9r88m5can-ghc-8.6.5/bin/hsc2hs
No hscolour found
No jhc found
Using ld found on system at:
/nix/store/q91askppkv5sph6swscbiy3r613cv7xg-binutils-wrapper-2.31.1/bin/ld
No pkg-config found
Using runghc version 8.6.5 found on system at:
/nix/store/8b732fcj71j3mxp99g8104q9r88m5can-ghc-8.6.5/bin/runghc
Using strip version 2.31 found on system at:
/nix/store/zizh5qzhcn4wzm06z99297ckalwrrpfk-binutils-2.31.1/bin/strip
Using tar found on system at:
/nix/store/lxyzb5ijv5rijj6lfykhr5lhgcx3jlcw-gnutar-1.32/bin/tar
No uhc found
*** abort because of serious configure-time warning from Cabal
builder for '/nix/store/szlagm7mcld43skv1f69v0jziw8mdz9p-stack2nix-0.2.3.drv' failed with exit code 1
error: build of '/nix/store/szlagm7mcld43skv1f69v0jziw8mdz9p-stack2nix-0.2.3.drv' failed
```
Specifically:
```
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires Glob-0.9.3-9B6oXg2vpb42MU1eElT1lC
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires Glob-0.9.3-KHBn3YwCApoLGnaJM34ACd
      package yaml (yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package rio-prettyprint (rio-prettyprint-0.1.0.0-AoqyxOUMRwREaMSRQ12KDD) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package persistent-template (persistent-template-2.5.4-2y3f4lHyNvT4E2Gu6rECLE) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package persistent-sqlite (persistent-sqlite-2.9.3-7jUIePpfAi8H2TFCwHp6pI) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package persistent (persistent-2.9.2-DfOc6D8a3qUGfvG0iMm5xR) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package path (path-0.6.1-KMuBF9yvIuTDKEVtCuM0rj) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package mustache (mustache-2.3.0-KTIBD7PQEOQErdplpVlnSR) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package http-conduit (http-conduit-2.3.7.1-JkdAE93YH4oCT3sJq7ZLpQ) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package aeson-compat (aeson-compat-0.3.9-JgHkZFFdsefEo0fRE1BENJ) requires aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8
      package yaml (yaml-0.11.0.0-2n17LtaVUMc9gdGvw4uDoZ) requires aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf
      package hackage-db (hackage-db-2.0.1-8oJhnCsTfnIALvibNV7UDY) requires aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf
      package distribution-nixpkgs (distribution-nixpkgs-1.2-5JWE7KUvdws75R68mEEQZ6) requires aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf
      package cabal2nix (cabal2nix-2.14.4-44T1cm8MgphGEsqEZ0uHc7) requires aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf
      package hspec-core (hspec-core-2.6.1-LWtxMGlQn3m9NmjvtHdBIb) requires ansi-terminal-0.8.2-3u77sgUYOmx5VpFzqliI58
      package ansi-wl-pprint (ansi-wl-pprint-0.6.8.2-FavuR50rvZs3UXCXkBzL8N) requires ansi-terminal-0.8.2-3u77sgUYOmx5VpFzqliI58
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires ansi-terminal-0.9.1-KAtSkkD7GHFKoP9eT8kWXE
      package rio-prettyprint (rio-prettyprint-0.1.0.0-AoqyxOUMRwREaMSRQ12KDD) requires ansi-terminal-0.9.1-KAtSkkD7GHFKoP9eT8kWXE
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires ansi-terminal-0.9.1-KAtSkkD7GHFKoP9eT8kWXE
      package ansi-wl-pprint (ansi-wl-pprint-0.6.8.2-6dgqo8LvAqzBJCfQ5Iv8Cq) requires ansi-terminal-0.9.1-KAtSkkD7GHFKoP9eT8kWXE
      package optparse-applicative (optparse-applicative-0.14.3.0-I3AKLiM4rJBI7tDZELNXQL) requires ansi-wl-pprint-0.6.8.2-6dgqo8LvAqzBJCfQ5Iv8Cq
      package optparse-applicative (optparse-applicative-0.14.3.0-DPUC5foCXxdFasYzDNFLT4) requires ansi-wl-pprint-0.6.8.2-FavuR50rvZs3UXCXkBzL8N
      package cabal2nix (cabal2nix-2.14.4-44T1cm8MgphGEsqEZ0uHc7) requires ansi-wl-pprint-0.6.8.2-FavuR50rvZs3UXCXkBzL8N
      package x509-validation (x509-validation-1.6.11-C9T3eS55ZR2ERVM6vfwc7C) requires asn1-encoding-0.9.5-6rF7ENdNi8sEfwiD5bAdQ1
      package x509-store (x509-store-1.6.7-KXSG0KUjyVg6yR4pxD6Eq7) requires asn1-encoding-0.9.5-6rF7ENdNi8sEfwiD5bAdQ1
      package x509 (x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM) requires asn1-encoding-0.9.5-6rF7ENdNi8sEfwiD5bAdQ1
      package tls (tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF) requires asn1-encoding-0.9.5-6rF7ENdNi8sEfwiD5bAdQ1
      package asn1-parse (asn1-parse-0.9.4-BqevSodunVYC4uhRswg9Rz) requires asn1-encoding-0.9.5-6rF7ENdNi8sEfwiD5bAdQ1
      package x509-validation (x509-validation-1.6.11-5FbJIsB5wW7JY1wyVVOf8z) requires asn1-encoding-0.9.5-FhiKuS3iu6ZFi2XLQhRJFU
      package x509-store (x509-store-1.6.7-KBi3LpzaV5M3ZTlotzeBEs) requires asn1-encoding-0.9.5-FhiKuS3iu6ZFi2XLQhRJFU
      package x509 (x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz) requires asn1-encoding-0.9.5-FhiKuS3iu6ZFi2XLQhRJFU
      package tls (tls-1.4.1-BCdgi0Bvl1zLSyHa7GI4Ot) requires asn1-encoding-0.9.5-FhiKuS3iu6ZFi2XLQhRJFU
      package asn1-parse (asn1-parse-0.9.4-KnvLTdYww4b6UIre8En9xO) requires asn1-encoding-0.9.5-FhiKuS3iu6ZFi2XLQhRJFU
      package x509 (x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM) requires asn1-parse-0.9.4-BqevSodunVYC4uhRswg9Rz
      package x509 (x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz) requires asn1-parse-0.9.4-KnvLTdYww4b6UIre8En9xO
      package x509-validation (x509-validation-1.6.11-C9T3eS55ZR2ERVM6vfwc7C) requires asn1-types-0.3.2-6r3dY98aBFNHgLTkqVMNe3
      package x509-store (x509-store-1.6.7-KXSG0KUjyVg6yR4pxD6Eq7) requires asn1-types-0.3.2-6r3dY98aBFNHgLTkqVMNe3
      package x509 (x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM) requires asn1-types-0.3.2-6r3dY98aBFNHgLTkqVMNe3
      package tls (tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF) requires asn1-types-0.3.2-6r3dY98aBFNHgLTkqVMNe3
      package asn1-parse (asn1-parse-0.9.4-BqevSodunVYC4uhRswg9Rz) requires asn1-types-0.3.2-6r3dY98aBFNHgLTkqVMNe3
      package asn1-encoding (asn1-encoding-0.9.5-6rF7ENdNi8sEfwiD5bAdQ1) requires asn1-types-0.3.2-6r3dY98aBFNHgLTkqVMNe3
      package x509-validation (x509-validation-1.6.11-5FbJIsB5wW7JY1wyVVOf8z) requires asn1-types-0.3.2-K2VbQ7S5TAtHguRfOLkdnC
      package x509-store (x509-store-1.6.7-KBi3LpzaV5M3ZTlotzeBEs) requires asn1-types-0.3.2-K2VbQ7S5TAtHguRfOLkdnC
      package x509 (x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz) requires asn1-types-0.3.2-K2VbQ7S5TAtHguRfOLkdnC
      package tls (tls-1.4.1-BCdgi0Bvl1zLSyHa7GI4Ot) requires asn1-types-0.3.2-K2VbQ7S5TAtHguRfOLkdnC
      package asn1-parse (asn1-parse-0.9.4-KnvLTdYww4b6UIre8En9xO) requires asn1-types-0.3.2-K2VbQ7S5TAtHguRfOLkdnC
      package asn1-encoding (asn1-encoding-0.9.5-FhiKuS3iu6ZFi2XLQhRJFU) requires asn1-types-0.3.2-K2VbQ7S5TAtHguRfOLkdnC
      package unliftio (unliftio-0.2.11-KZuYB3HdwSzKAMrXNAcClL) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package typed-process (typed-process-0.2.4.1-GFqYdzQJbQfLtZHOy8iZmG) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package tls (tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package streaming-commons (streaming-commons-0.2.1.1-FUfm16HToL7HbSEezaYAZR) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package stack2nix (stack2nix-0.2.3) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package shelly (shelly-1.8.0-5aEQu4p06l61onT762tUkA) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package lifted-async (lifted-async-0.10.0.4-7PW7bGSabajGFkGtwgAKZn) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package hinotify (hinotify-0.4-3aAqEAPiMEL9x0CNzp4pFr) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package fsnotify (fsnotify-0.3.0.1-8yz5QH2mmbv9Ex2Oik60LJ) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package conduit-extra (conduit-extra-1.3.2-IHdnuMmmneLFIVctPRcYx3) requires async-2.2.2-IdVnK7c0q0R1LSBCb0pppm
      package tls (tls-1.4.1-BCdgi0Bvl1zLSyHa7GI4Ot) requires async-2.2.2-JWBWwFBLZrE9yu7zvUgEG6
      package streaming-commons (streaming-commons-0.2.1.1-FlRdlPJlGNSJbyTzpNvhul) requires async-2.2.2-JWBWwFBLZrE9yu7zvUgEG6
      package yaml (yaml-0.11.0.0-2n17LtaVUMc9gdGvw4uDoZ) requires attoparsec-0.13.2.2-8UxMlIZvemBLq9ccumkTX9
      package aeson (aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf) requires attoparsec-0.13.2.2-8UxMlIZvemBLq9ccumkTX9
      package yaml (yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp) requires attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s
      package persistent (persistent-2.9.2-DfOc6D8a3qUGfvG0iMm5xR) requires attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s
      package http-conduit (http-conduit-2.3.7.1-JkdAE93YH4oCT3sJq7ZLpQ) requires attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s
      package http-api-data (http-api-data-0.4-31MrWM4bIQf7K9xPQI2zhN) requires attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s
      package conduit-extra (conduit-extra-1.3.2-IHdnuMmmneLFIVctPRcYx3) requires attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s
      package attoparsec-iso8601 (attoparsec-iso8601-1.0.1.0-590pvMCKVJVIGzFbckNDZr) requires attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s
      package aeson-compat (aeson-compat-0.3.9-JgHkZFFdsefEo0fRE1BENJ) requires attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s
      package aeson (aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8) requires attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s
      package transformers-base (transformers-base-0.4.5.2-8wHzy5veA2O9Twdm89Cj57) requires base-orphans-0.8.1-6quY3gsGrpA6Qv1S1Nbo5w
      package semigroupoids (semigroupoids-5.3.2-HSx6XNjV25bDULaUfN7exa) requires base-orphans-0.8.1-6quY3gsGrpA6Qv1S1Nbo5w
      package profunctors (profunctors-5.3-5BlpiLnFAtMBqupQd8m1Pz) requires base-orphans-0.8.1-6quY3gsGrpA6Qv1S1Nbo5w
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires base-orphans-0.8.1-6quY3gsGrpA6Qv1S1Nbo5w
      package distributive (distributive-0.6-5VT9gEuIMIWIWZP0bQyBqr) requires base-orphans-0.8.1-6quY3gsGrpA6Qv1S1Nbo5w
      package bifunctors (bifunctors-5.5.4-KF8D7y6zc7pFHG38ljhagY) requires base-orphans-0.8.1-6quY3gsGrpA6Qv1S1Nbo5w
      package transformers-base (transformers-base-0.4.5.2-BVFnqUJbpUxHBHvTUpxCkg) requires base-orphans-0.8.1-Hha8PND6AkB9DfRkdBqlbD
      package semigroupoids (semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w) requires base-orphans-0.8.1-Hha8PND6AkB9DfRkdBqlbD
      package profunctors (profunctors-5.3-I9aM6CcE8gS6mFstfozTCX) requires base-orphans-0.8.1-Hha8PND6AkB9DfRkdBqlbD
      package lens (lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm) requires base-orphans-0.8.1-Hha8PND6AkB9DfRkdBqlbD
      package distributive (distributive-0.6-1dzUQSpibNZL6JYTZvpxLZ) requires base-orphans-0.8.1-Hha8PND6AkB9DfRkdBqlbD
      package bifunctors (bifunctors-5.5.4-2Rc9QNMFQQu33fAR8LhBVW) requires base-orphans-0.8.1-Hha8PND6AkB9DfRkdBqlbD
      package semigroupoids (semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w) requires bifunctors-5.5.4-2Rc9QNMFQQu33fAR8LhBVW
      package profunctors (profunctors-5.3-I9aM6CcE8gS6mFstfozTCX) requires bifunctors-5.5.4-2Rc9QNMFQQu33fAR8LhBVW
      package lens (lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm) requires bifunctors-5.5.4-2Rc9QNMFQQu33fAR8LhBVW
      package invariant (invariant-0.5.3-MwQsGpgCfw4eXGdt9vwvR) requires bifunctors-5.5.4-2Rc9QNMFQQu33fAR8LhBVW
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires bifunctors-5.5.4-2Rc9QNMFQQu33fAR8LhBVW
      package semigroupoids (semigroupoids-5.3.2-HSx6XNjV25bDULaUfN7exa) requires bifunctors-5.5.4-KF8D7y6zc7pFHG38ljhagY
      package profunctors (profunctors-5.3-5BlpiLnFAtMBqupQd8m1Pz) requires bifunctors-5.5.4-KF8D7y6zc7pFHG38ljhagY
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires bifunctors-5.5.4-KF8D7y6zc7pFHG38ljhagY
      package either (either-5.0.1.1-EO1gNlulDn3E5hltBwW24H) requires bifunctors-5.5.4-KF8D7y6zc7pFHG38ljhagY
      package http-client (http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2) requires blaze-builder-0.4.1.0-7TKfDspDgIJ5HvxZYaJ8e4
      package blaze-markup (blaze-markup-0.8.2.2-GCGnxNVSZ4nA3JskPQoSZo) requires blaze-builder-0.4.1.0-7TKfDspDgIJ5HvxZYaJ8e4
      package blaze-html (blaze-html-0.9.1.1-1P7Qv7aIwV13KAQrL5MLmU) requires blaze-builder-0.4.1.0-7TKfDspDgIJ5HvxZYaJ8e4
      package http-client (http-client-0.5.14-7gWP5p5BhZG1oLPIG9CGyy) requires blaze-builder-0.4.1.0-J6veHQLoGyv52zteT8TW8M
      package http-types (http-types-0.12.3-F3S1KX3PiheDd1YpeZYmUv) requires case-insensitive-1.2.0.11-9CrUfvMu9rkCkmR9zDROmV
      package http-client-tls (http-client-tls-0.3.5.3-6KuZngd0RGSATaSYL48cIL) requires case-insensitive-1.2.0.11-9CrUfvMu9rkCkmR9zDROmV
      package http-client (http-client-0.5.14-7gWP5p5BhZG1oLPIG9CGyy) requires case-insensitive-1.2.0.11-9CrUfvMu9rkCkmR9zDROmV
      package megaparsec (megaparsec-7.0.5-ETyCoixwPCC3nYN4M1my4A) requires case-insensitive-1.2.0.11-BJKLggeymuoKCqf54ZNXc3
      package http-types (http-types-0.12.3-DlgZzOhnsEHBtf0dkXNcif) requires case-insensitive-1.2.0.11-BJKLggeymuoKCqf54ZNXc3
      package http-client-tls (http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje) requires case-insensitive-1.2.0.11-BJKLggeymuoKCqf54ZNXc3
      package http-client (http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2) requires case-insensitive-1.2.0.11-BJKLggeymuoKCqf54ZNXc3
      package tls (tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF) requires cereal-0.5.8.1-4dUQxCG9fm4JdeDxHMzTip
      package socks (socks-0.5.6-1UwtcojgvIDCeanJgS5u8P) requires cereal-0.5.8.1-4dUQxCG9fm4JdeDxHMzTip
      package tls (tls-1.4.1-BCdgi0Bvl1zLSyHa7GI4Ot) requires cereal-0.5.8.1-EAWZBxR0KZJEr6EaZQf4G7
      package socks (socks-0.5.6-A1Vms538D3Hi4AUrkFwwk) requires cereal-0.5.8.1-EAWZBxR0KZJEr6EaZQf4G7
      package semigroupoids (semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w) requires comonad-5.0.5-2VANgiq6UzT8iSkiGWFiKf
      package profunctors (profunctors-5.3-I9aM6CcE8gS6mFstfozTCX) requires comonad-5.0.5-2VANgiq6UzT8iSkiGWFiKf
      package lens (lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm) requires comonad-5.0.5-2VANgiq6UzT8iSkiGWFiKf
      package kan-extensions (kan-extensions-5.2-7JF22f0nb448RUmT1pK1Nz) requires comonad-5.0.5-2VANgiq6UzT8iSkiGWFiKf
      package invariant (invariant-0.5.3-MwQsGpgCfw4eXGdt9vwvR) requires comonad-5.0.5-2VANgiq6UzT8iSkiGWFiKf
      package free (free-5.1.1-5Tckud41MNe8XDqSu22Ytx) requires comonad-5.0.5-2VANgiq6UzT8iSkiGWFiKf
      package bifunctors (bifunctors-5.5.4-2Rc9QNMFQQu33fAR8LhBVW) requires comonad-5.0.5-2VANgiq6UzT8iSkiGWFiKf
      package adjunctions (adjunctions-4.4-Ji0FKHea68rTSWY5kqiS3) requires comonad-5.0.5-2VANgiq6UzT8iSkiGWFiKf
      package semigroupoids (semigroupoids-5.3.2-HSx6XNjV25bDULaUfN7exa) requires comonad-5.0.5-E5fB7LWVJyLIPJyoYNibL8
      package profunctors (profunctors-5.3-5BlpiLnFAtMBqupQd8m1Pz) requires comonad-5.0.5-E5fB7LWVJyLIPJyoYNibL8
      package bifunctors (bifunctors-5.5.4-KF8D7y6zc7pFHG38ljhagY) requires comonad-5.0.5-E5fB7LWVJyLIPJyoYNibL8
      package yaml (yaml-0.11.0.0-2n17LtaVUMc9gdGvw4uDoZ) requires conduit-1.3.1.1-3rGCLCMsV2E6XuzyM9yOlK
      package libyaml (libyaml-0.1.1.0-9699o623LZVGxuGkX2XBM) requires conduit-1.3.1.1-3rGCLCMsV2E6XuzyM9yOlK
      package yaml (yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package tar-conduit (tar-conduit-0.3.2-9daVeR4YQKsK4bhR6b8OoU) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package project-template (project-template-0.2.0.1-JxANc5jydbZ1oTneCa1VCw) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package persistent-sqlite (persistent-sqlite-2.9.3-7jUIePpfAi8H2TFCwHp6pI) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package persistent (persistent-2.9.2-DfOc6D8a3qUGfvG0iMm5xR) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package monad-logger (monad-logger-0.3.30-9RuPTmGTf2J9y5DKl0nRQH) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package libyaml (libyaml-0.1.1.0-FeYDCCP42fM3GUw78bB2TM) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package http-download (http-download-0.1.0.0-IwPoPDxLAlWGrLDZ1FWzuh) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package http-conduit (http-conduit-2.3.7.1-JkdAE93YH4oCT3sJq7ZLpQ) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package cryptonite-conduit (cryptonite-conduit-0.2.2-KasCaMVxRH83xjXNSojhRm) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package conduit-extra (conduit-extra-1.3.2-IHdnuMmmneLFIVctPRcYx3) requires conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ
      package http-client-tls (http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje) requires connection-0.2.8-F55dP3sRkEn4N9J3akKLyc
      package http-client-tls (http-client-tls-0.3.5.3-6KuZngd0RGSATaSYL48cIL) requires connection-0.2.8-JJLntdNVM9sGbb0XSCvX5E
      package http-client (http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2) requires cookie-0.4.4-CyNqETvsxb4F1Cs8w5xzza
      package http-api-data (http-api-data-0.4-31MrWM4bIQf7K9xPQI2zhN) requires cookie-0.4.4-CyNqETvsxb4F1Cs8w5xzza
      package http-client (http-client-0.5.14-7gWP5p5BhZG1oLPIG9CGyy) requires cookie-0.4.4-KTbZ4pmyrfKKNyh74ica7c
      package semigroupoids (semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w) requires distributive-0.6-1dzUQSpibNZL6JYTZvpxLZ
      package profunctors (profunctors-5.3-I9aM6CcE8gS6mFstfozTCX) requires distributive-0.6-1dzUQSpibNZL6JYTZvpxLZ
      package lens (lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm) requires distributive-0.6-1dzUQSpibNZL6JYTZvpxLZ
      package kan-extensions (kan-extensions-5.2-7JF22f0nb448RUmT1pK1Nz) requires distributive-0.6-1dzUQSpibNZL6JYTZvpxLZ
      package free (free-5.1.1-5Tckud41MNe8XDqSu22Ytx) requires distributive-0.6-1dzUQSpibNZL6JYTZvpxLZ
      package comonad (comonad-5.0.5-2VANgiq6UzT8iSkiGWFiKf) requires distributive-0.6-1dzUQSpibNZL6JYTZvpxLZ
      package adjunctions (adjunctions-4.4-Ji0FKHea68rTSWY5kqiS3) requires distributive-0.6-1dzUQSpibNZL6JYTZvpxLZ
      package semigroupoids (semigroupoids-5.3.2-HSx6XNjV25bDULaUfN7exa) requires distributive-0.6-5VT9gEuIMIWIWZP0bQyBqr
      package profunctors (profunctors-5.3-5BlpiLnFAtMBqupQd8m1Pz) requires distributive-0.6-5VT9gEuIMIWIWZP0bQyBqr
      package comonad (comonad-5.0.5-E5fB7LWVJyLIPJyoYNibL8) requires distributive-0.6-5VT9gEuIMIWIWZP0bQyBqr
      package temporary (temporary-1.3-HhgweCPDU5lCtM9s42siL3) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package shelly (shelly-1.8.0-5aEQu4p06l61onT762tUkA) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package safe-exceptions (safe-exceptions-0.1.7.0-HlNJEq6UXEmIku7xiUThAS) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package rio-orphans (rio-orphans-0.1.1.0-DmcUpFy3Civ6Ko1MbCziDM) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package rio (rio-0.1.9.2-7g33fssRjhAIiarMLHKDnf) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package retry (retry-0.7.7.0-2TBq3yeQo6s64TS0Fbbjhd) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package resourcet (resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package path-io (path-io-1.4.2-K9POV9564Hd17ErG4UK71Z) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package path (path-0.6.1-KMuBF9yvIuTDKEVtCuM0rj) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package monad-logger (monad-logger-0.3.30-9RuPTmGTf2J9y5DKl0nRQH) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package http-download (http-download-0.1.0.0-IwPoPDxLAlWGrLDZ1FWzuh) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package http-client-tls (http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package http-client (http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package cryptonite-conduit (cryptonite-conduit-0.2.2-KasCaMVxRH83xjXNSojhRm) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package conduit (conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package aeson-compat (aeson-compat-0.3.9-JgHkZFFdsefEo0fRE1BENJ) requires exceptions-0.10.2-3DLbCdEvsi7EMHiVULztg5
      package temporary (temporary-1.3-8igR80UD6uc39EgXnCyPGP) requires exceptions-0.10.2-CMeOYMNNxc1zrJBrMlvso
      package resourcet (resourcet-1.2.2-8m0zUg6ssil9RccTo03pbl) requires exceptions-0.10.2-CMeOYMNNxc1zrJBrMlvso
      package lens (lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm) requires exceptions-0.10.2-CMeOYMNNxc1zrJBrMlvso
      package http-client-tls (http-client-tls-0.3.5.3-6KuZngd0RGSATaSYL48cIL) requires exceptions-0.10.2-CMeOYMNNxc1zrJBrMlvso
      package http-client (http-client-0.5.14-7gWP5p5BhZG1oLPIG9CGyy) requires exceptions-0.10.2-CMeOYMNNxc1zrJBrMlvso
      package free (free-5.1.1-5Tckud41MNe8XDqSu22Ytx) requires exceptions-0.10.2-CMeOYMNNxc1zrJBrMlvso
      package conduit (conduit-1.3.1.1-3rGCLCMsV2E6XuzyM9yOlK) requires exceptions-0.10.2-CMeOYMNNxc1zrJBrMlvso
      package uuid-types (uuid-types-1.0.3-84NDyF3oYa96Wxm0mc0adD) requires hashable-1.2.7.0-6I2QtMiufsI9ruKWE84ksw
      package unordered-containers (unordered-containers-0.2.10.0-BNp5VEYbHwv2aIk6gYCAdA) requires hashable-1.2.7.0-6I2QtMiufsI9ruKWE84ksw
      package semigroupoids (semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w) requires hashable-1.2.7.0-6I2QtMiufsI9ruKWE84ksw
      package scientific (scientific-0.3.6.2-EhVTnGr2DBgGHIsSsisTtP) requires hashable-1.2.7.0-6I2QtMiufsI9ruKWE84ksw
      package mono-traversable (mono-traversable-1.0.11.0-3YMB0f5FlWTG0BwmdV0Sep) requires hashable-1.2.7.0-6I2QtMiufsI9ruKWE84ksw
      package lens (lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm) requires hashable-1.2.7.0-6I2QtMiufsI9ruKWE84ksw
      package case-insensitive (case-insensitive-1.2.0.11-9CrUfvMu9rkCkmR9zDROmV) requires hashable-1.2.7.0-6I2QtMiufsI9ruKWE84ksw
      package async (async-2.2.2-JWBWwFBLZrE9yu7zvUgEG6) requires hashable-1.2.7.0-6I2QtMiufsI9ruKWE84ksw
      package aeson (aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf) requires hashable-1.2.7.0-6I2QtMiufsI9ruKWE84ksw
      package uuid-types (uuid-types-1.0.3-9OjFldfyri3IZn7piix6Wa) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package unordered-containers (unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package semigroupoids (semigroupoids-5.3.2-HSx6XNjV25bDULaUfN7exa) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package scientific (scientific-0.3.6.2-FxKLIIx7ousFbiO6FrJqlS) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package rio (rio-0.1.9.2-7g33fssRjhAIiarMLHKDnf) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package resource-pool (resource-pool-0.2.3.2-CsBSuPUp5SK9nE3406pSc4) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package path (path-0.6.1-KMuBF9yvIuTDKEVtCuM0rj) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package mono-traversable (mono-traversable-1.0.11.0-9AIHXGv32kQBo0LwrhozWh) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package http-api-data (http-api-data-0.4-31MrWM4bIQf7K9xPQI2zhN) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package constraints (constraints-0.10.1-6k15XuceeDFKjkvNLJBAST) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package case-insensitive (case-insensitive-1.2.0.11-BJKLggeymuoKCqf54ZNXc3) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package async (async-2.2.2-IdVnK7c0q0R1LSBCb0pppm) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package aeson-compat (aeson-compat-0.3.9-JgHkZFFdsefEo0fRE1BENJ) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package aeson (aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8) requires hashable-1.2.7.0-Gxak1aSlFFY3Hm9s2TVBFu
      package x509-validation (x509-validation-1.6.11-5FbJIsB5wW7JY1wyVVOf8z) requires hourglass-0.2.12-DT3wkJpaZn8IwNMqMuIpVl
      package x509 (x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz) requires hourglass-0.2.12-DT3wkJpaZn8IwNMqMuIpVl
      package asn1-types (asn1-types-0.3.2-K2VbQ7S5TAtHguRfOLkdnC) requires hourglass-0.2.12-DT3wkJpaZn8IwNMqMuIpVl
      package asn1-encoding (asn1-encoding-0.9.5-FhiKuS3iu6ZFi2XLQhRJFU) requires hourglass-0.2.12-DT3wkJpaZn8IwNMqMuIpVl
      package x509-validation (x509-validation-1.6.11-C9T3eS55ZR2ERVM6vfwc7C) requires hourglass-0.2.12-JZKm4VHVXd1QRQqSLuJWg
      package x509 (x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM) requires hourglass-0.2.12-JZKm4VHVXd1QRQqSLuJWg
      package asn1-types (asn1-types-0.3.2-6r3dY98aBFNHgLTkqVMNe3) requires hourglass-0.2.12-JZKm4VHVXd1QRQqSLuJWg
      package asn1-encoding (asn1-encoding-0.9.5-6rF7ENdNi8sEfwiD5bAdQ1) requires hourglass-0.2.12-JZKm4VHVXd1QRQqSLuJWg
      package cabal2nix (cabal2nix-2.14.4-44T1cm8MgphGEsqEZ0uHc7) requires hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY
      package http-client-tls (http-client-tls-0.3.5.3-6KuZngd0RGSATaSYL48cIL) requires http-client-0.5.14-7gWP5p5BhZG1oLPIG9CGyy
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires http-client-0.5.14-7gWP5p5BhZG1oLPIG9CGyy
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2
      package http-download (http-download-0.1.0.0-IwPoPDxLAlWGrLDZ1FWzuh) requires http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2
      package http-conduit (http-conduit-2.3.7.1-JkdAE93YH4oCT3sJq7ZLpQ) requires http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2
      package http-client-tls (http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje) requires http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires http-client-tls-0.3.5.3-6KuZngd0RGSATaSYL48cIL
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje
      package http-conduit (http-conduit-2.3.7.1-JkdAE93YH4oCT3sJq7ZLpQ) requires http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires http-types-0.12.3-DlgZzOhnsEHBtf0dkXNcif
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires http-types-0.12.3-DlgZzOhnsEHBtf0dkXNcif
      package http-download (http-download-0.1.0.0-IwPoPDxLAlWGrLDZ1FWzuh) requires http-types-0.12.3-DlgZzOhnsEHBtf0dkXNcif
      package http-conduit (http-conduit-2.3.7.1-JkdAE93YH4oCT3sJq7ZLpQ) requires http-types-0.12.3-DlgZzOhnsEHBtf0dkXNcif
      package http-client-tls (http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje) requires http-types-0.12.3-DlgZzOhnsEHBtf0dkXNcif
      package http-client (http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2) requires http-types-0.12.3-DlgZzOhnsEHBtf0dkXNcif
      package http-api-data (http-api-data-0.4-31MrWM4bIQf7K9xPQI2zhN) requires http-types-0.12.3-DlgZzOhnsEHBtf0dkXNcif
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires http-types-0.12.3-DlgZzOhnsEHBtf0dkXNcif
      package http-client-tls (http-client-tls-0.3.5.3-6KuZngd0RGSATaSYL48cIL) requires http-types-0.12.3-F3S1KX3PiheDd1YpeZYmUv
      package http-client (http-client-0.5.14-7gWP5p5BhZG1oLPIG9CGyy) requires http-types-0.12.3-F3S1KX3PiheDd1YpeZYmUv
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires http-types-0.12.3-F3S1KX3PiheDd1YpeZYmUv
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires infer-license-0.2.0-6Sf1KJKF8nk7HBP76TdOgB
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires infer-license-0.2.0-8DQTl7b3Ba89rOtwXlPOW4
      package yaml (yaml-0.11.0.0-2n17LtaVUMc9gdGvw4uDoZ) requires libyaml-0.1.1.0-9699o623LZVGxuGkX2XBM
      package yaml (yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp) requires libyaml-0.1.1.0-FeYDCCP42fM3GUw78bB2TM
      package conduit (conduit-1.3.1.1-3rGCLCMsV2E6XuzyM9yOlK) requires mono-traversable-1.0.11.0-3YMB0f5FlWTG0BwmdV0Sep
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires mono-traversable-1.0.11.0-9AIHXGv32kQBo0LwrhozWh
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires mono-traversable-1.0.11.0-9AIHXGv32kQBo0LwrhozWh
      package conduit (conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ) requires mono-traversable-1.0.11.0-9AIHXGv32kQBo0LwrhozWh
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires network-uri-2.6.1.0-4y0XnffJXHUCa51dRzWLd6
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires network-uri-2.6.1.0-4y0XnffJXHUCa51dRzWLd6
      package http-client-tls (http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje) requires network-uri-2.6.1.0-4y0XnffJXHUCa51dRzWLd6
      package http-client (http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2) requires network-uri-2.6.1.0-4y0XnffJXHUCa51dRzWLd6
      package hackage-security (hackage-security-0.5.3.0-1AF66SY1dV21M41oMGU626) requires network-uri-2.6.1.0-4y0XnffJXHUCa51dRzWLd6
      package http-client-tls (http-client-tls-0.3.5.3-6KuZngd0RGSATaSYL48cIL) requires network-uri-2.6.1.0-A8OLDSAIs4YFpy4ppRrA3O
      package http-client (http-client-0.5.14-7gWP5p5BhZG1oLPIG9CGyy) requires network-uri-2.6.1.0-A8OLDSAIs4YFpy4ppRrA3O
      package stack2nix (stack2nix-0.2.3) requires optparse-applicative-0.14.3.0-DPUC5foCXxdFasYzDNFLT4
      package stack2nix (stack2nix-0.2.3) requires optparse-applicative-0.14.3.0-DPUC5foCXxdFasYzDNFLT4
      package cabal2nix (cabal2nix-2.14.4-44T1cm8MgphGEsqEZ0uHc7) requires optparse-applicative-0.14.3.0-DPUC5foCXxdFasYzDNFLT4
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires optparse-applicative-0.14.3.0-I3AKLiM4rJBI7tDZELNXQL
      package x509-validation (x509-validation-1.6.11-C9T3eS55ZR2ERVM6vfwc7C) requires pem-0.2.4-4mwFXf0tjGM4N15jGd0t3q
      package x509-system (x509-system-1.6.6-D8hTxshDcMkCSca41w8G6A) requires pem-0.2.4-4mwFXf0tjGM4N15jGd0t3q
      package x509-store (x509-store-1.6.7-KXSG0KUjyVg6yR4pxD6Eq7) requires pem-0.2.4-4mwFXf0tjGM4N15jGd0t3q
      package x509 (x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM) requires pem-0.2.4-4mwFXf0tjGM4N15jGd0t3q
      package x509-validation (x509-validation-1.6.11-5FbJIsB5wW7JY1wyVVOf8z) requires pem-0.2.4-59nWA4Csi6fJhh5puwtTzT
      package x509-system (x509-system-1.6.6-IAb6Hg7dJSQ4pf0GYRBQhl) requires pem-0.2.4-59nWA4Csi6fJhh5puwtTzT
      package x509-store (x509-store-1.6.7-KBi3LpzaV5M3ZTlotzeBEs) requires pem-0.2.4-59nWA4Csi6fJhh5puwtTzT
      package x509 (x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz) requires pem-0.2.4-59nWA4Csi6fJhh5puwtTzT
      package either (either-5.0.1.1-EO1gNlulDn3E5hltBwW24H) requires profunctors-5.3-5BlpiLnFAtMBqupQd8m1Pz
      package lens (lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm) requires profunctors-5.3-I9aM6CcE8gS6mFstfozTCX
      package kan-extensions (kan-extensions-5.2-7JF22f0nb448RUmT1pK1Nz) requires profunctors-5.3-I9aM6CcE8gS6mFstfozTCX
      package invariant (invariant-0.5.3-MwQsGpgCfw4eXGdt9vwvR) requires profunctors-5.3-I9aM6CcE8gS6mFstfozTCX
      package free (free-5.1.1-5Tckud41MNe8XDqSu22Ytx) requires profunctors-5.3-I9aM6CcE8gS6mFstfozTCX
      package adjunctions (adjunctions-4.4-Ji0FKHea68rTSWY5kqiS3) requires profunctors-5.3-I9aM6CcE8gS6mFstfozTCX
      package yaml (yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package rio-orphans (rio-orphans-0.1.1.0-DmcUpFy3Civ6Ko1MbCziDM) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package project-template (project-template-0.2.0.1-JxANc5jydbZ1oTneCa1VCw) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package persistent-sqlite (persistent-sqlite-2.9.3-7jUIePpfAi8H2TFCwHp6pI) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package persistent (persistent-2.9.2-DfOc6D8a3qUGfvG0iMm5xR) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package monad-logger (monad-logger-0.3.30-9RuPTmGTf2J9y5DKl0nRQH) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package libyaml (libyaml-0.1.1.0-FeYDCCP42fM3GUw78bB2TM) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package http-conduit (http-conduit-2.3.7.1-JkdAE93YH4oCT3sJq7ZLpQ) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package cryptonite-conduit (cryptonite-conduit-0.2.2-KasCaMVxRH83xjXNSojhRm) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package conduit-extra (conduit-extra-1.3.2-IHdnuMmmneLFIVctPRcYx3) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package conduit (conduit-1.3.1.1-78E9Df4dERA9G9elltJ9AZ) requires resourcet-1.2.2-4J9NEwQvOqm872dvJoX85i
      package yaml (yaml-0.11.0.0-2n17LtaVUMc9gdGvw4uDoZ) requires resourcet-1.2.2-8m0zUg6ssil9RccTo03pbl
      package libyaml (libyaml-0.1.1.0-9699o623LZVGxuGkX2XBM) requires resourcet-1.2.2-8m0zUg6ssil9RccTo03pbl
      package conduit (conduit-1.3.1.1-3rGCLCMsV2E6XuzyM9yOlK) requires resourcet-1.2.2-8m0zUg6ssil9RccTo03pbl
      package yaml (yaml-0.11.0.0-2n17LtaVUMc9gdGvw4uDoZ) requires scientific-0.3.6.2-EhVTnGr2DBgGHIsSsisTtP
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires scientific-0.3.6.2-EhVTnGr2DBgGHIsSsisTtP
      package attoparsec (attoparsec-0.13.2.2-8UxMlIZvemBLq9ccumkTX9) requires scientific-0.3.6.2-EhVTnGr2DBgGHIsSsisTtP
      package aeson (aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf) requires scientific-0.3.6.2-EhVTnGr2DBgGHIsSsisTtP
      package yaml (yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp) requires scientific-0.3.6.2-FxKLIIx7ousFbiO6FrJqlS
      package persistent (persistent-2.9.2-DfOc6D8a3qUGfvG0iMm5xR) requires scientific-0.3.6.2-FxKLIIx7ousFbiO6FrJqlS
      package mustache (mustache-2.3.0-KTIBD7PQEOQErdplpVlnSR) requires scientific-0.3.6.2-FxKLIIx7ousFbiO6FrJqlS
      package megaparsec (megaparsec-7.0.5-ETyCoixwPCC3nYN4M1my4A) requires scientific-0.3.6.2-FxKLIIx7ousFbiO6FrJqlS
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires scientific-0.3.6.2-FxKLIIx7ousFbiO6FrJqlS
      package attoparsec (attoparsec-0.13.2.2-ItV14tmlJkd4QRToMzhF4s) requires scientific-0.3.6.2-FxKLIIx7ousFbiO6FrJqlS
      package aeson-compat (aeson-compat-0.3.9-JgHkZFFdsefEo0fRE1BENJ) requires scientific-0.3.6.2-FxKLIIx7ousFbiO6FrJqlS
      package aeson (aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8) requires scientific-0.3.6.2-FxKLIIx7ousFbiO6FrJqlS
      package lens (lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm) requires semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w
      package kan-extensions (kan-extensions-5.2-7JF22f0nb448RUmT1pK1Nz) requires semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w
      package free (free-5.1.1-5Tckud41MNe8XDqSu22Ytx) requires semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w
      package adjunctions (adjunctions-4.4-Ji0FKHea68rTSWY5kqiS3) requires semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w
      package either (either-5.0.1.1-EO1gNlulDn3E5hltBwW24H) requires semigroupoids-5.3.2-HSx6XNjV25bDULaUfN7exa
      package connection (connection-0.2.8-F55dP3sRkEn4N9J3akKLyc) requires socks-0.5.6-1UwtcojgvIDCeanJgS5u8P
      package connection (connection-0.2.8-JJLntdNVM9sGbb0XSCvX5E) requires socks-0.5.6-A1Vms538D3Hi4AUrkFwwk
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires streaming-commons-0.2.1.1-FUfm16HToL7HbSEezaYAZR
      package http-client (http-client-0.5.14-KmimoXGKYbG4hPqmhPUbE2) requires streaming-commons-0.2.1.1-FUfm16HToL7HbSEezaYAZR
      package conduit-extra (conduit-extra-1.3.2-IHdnuMmmneLFIVctPRcYx3) requires streaming-commons-0.2.1.1-FUfm16HToL7HbSEezaYAZR
      package http-client (http-client-0.5.14-7gWP5p5BhZG1oLPIG9CGyy) requires streaming-commons-0.2.1.1-FlRdlPJlGNSJbyTzpNvhul
      package stack2nix (stack2nix-0.2.3) requires temporary-1.3-8igR80UD6uc39EgXnCyPGP
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires temporary-1.3-HhgweCPDU5lCtM9s42siL3
      package path-io (path-io-1.4.2-K9POV9564Hd17ErG4UK71Z) requires temporary-1.3-HhgweCPDU5lCtM9s42siL3
      package infer-license (infer-license-0.2.0-8DQTl7b3Ba89rOtwXlPOW4) requires text-metrics-0.3.0-4tpoIqCo0xf8gtNQbTfvvC
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires text-metrics-0.3.0-HUwYzFGKiAw93F4VMXez0r
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires text-metrics-0.3.0-HUwYzFGKiAw93F4VMXez0r
      package infer-license (infer-license-0.2.0-6Sf1KJKF8nk7HBP76TdOgB) requires text-metrics-0.3.0-HUwYzFGKiAw93F4VMXez0r
      package http-client-tls (http-client-tls-0.3.5.3-6KuZngd0RGSATaSYL48cIL) requires tls-1.4.1-BCdgi0Bvl1zLSyHa7GI4Ot
      package connection (connection-0.2.8-JJLntdNVM9sGbb0XSCvX5E) requires tls-1.4.1-BCdgi0Bvl1zLSyHa7GI4Ot
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF
      package http-client-tls (http-client-tls-0.3.5.3-GVnOfoeAKNj4sufYl6neje) requires tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF
      package connection (connection-0.2.8-F55dP3sRkEn4N9J3akKLyc) requires tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF
      package shelly (shelly-1.8.0-5aEQu4p06l61onT762tUkA) requires transformers-base-0.4.5.2-8wHzy5veA2O9Twdm89Cj57
      package rio-orphans (rio-orphans-0.1.1.0-DmcUpFy3Civ6Ko1MbCziDM) requires transformers-base-0.4.5.2-8wHzy5veA2O9Twdm89Cj57
      package resource-pool (resource-pool-0.2.3.2-CsBSuPUp5SK9nE3406pSc4) requires transformers-base-0.4.5.2-8wHzy5veA2O9Twdm89Cj57
      package monad-logger (monad-logger-0.3.30-9RuPTmGTf2J9y5DKl0nRQH) requires transformers-base-0.4.5.2-8wHzy5veA2O9Twdm89Cj57
      package monad-control (monad-control-1.0.2.3-9CFOE6RVljnDbeEHE83nVA) requires transformers-base-0.4.5.2-8wHzy5veA2O9Twdm89Cj57
      package lifted-base (lifted-base-0.2.3.12-4A40pRjowUuISG6uZfZsJU) requires transformers-base-0.4.5.2-8wHzy5veA2O9Twdm89Cj57
      package lifted-async (lifted-async-0.10.0.4-7PW7bGSabajGFkGtwgAKZn) requires transformers-base-0.4.5.2-8wHzy5veA2O9Twdm89Cj57
      package enclosed-exceptions (enclosed-exceptions-1.0.3-Bl2z69yTUt58DJ8a4V2Gfw) requires transformers-base-0.4.5.2-8wHzy5veA2O9Twdm89Cj57
      package free (free-5.1.1-5Tckud41MNe8XDqSu22Ytx) requires transformers-base-0.4.5.2-BVFnqUJbpUxHBHvTUpxCkg
      package yaml (yaml-0.11.0.0-2n17LtaVUMc9gdGvw4uDoZ) requires unordered-containers-0.2.10.0-BNp5VEYbHwv2aIk6gYCAdA
      package semigroupoids (semigroupoids-5.3.2-BY3QPMjZuykJ1RLtJJnB9w) requires unordered-containers-0.2.10.0-BNp5VEYbHwv2aIk6gYCAdA
      package mono-traversable (mono-traversable-1.0.11.0-3YMB0f5FlWTG0BwmdV0Sep) requires unordered-containers-0.2.10.0-BNp5VEYbHwv2aIk6gYCAdA
      package lens (lens-4.17.1-4EkIHPdIfv5Iknzyo7SfXm) requires unordered-containers-0.2.10.0-BNp5VEYbHwv2aIk6gYCAdA
      package invariant (invariant-0.5.3-MwQsGpgCfw4eXGdt9vwvR) requires unordered-containers-0.2.10.0-BNp5VEYbHwv2aIk6gYCAdA
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires unordered-containers-0.2.10.0-BNp5VEYbHwv2aIk6gYCAdA
      package aeson (aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf) requires unordered-containers-0.2.10.0-BNp5VEYbHwv2aIk6gYCAdA
      package yaml (yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package semigroupoids (semigroupoids-5.3.2-HSx6XNjV25bDULaUfN7exa) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package rio (rio-0.1.9.2-7g33fssRjhAIiarMLHKDnf) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package persistent-template (persistent-template-2.5.4-2y3f4lHyNvT4E2Gu6rECLE) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package persistent-sqlite (persistent-sqlite-2.9.3-7jUIePpfAi8H2TFCwHp6pI) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package persistent (persistent-2.9.2-DfOc6D8a3qUGfvG0iMm5xR) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package mustache (mustache-2.3.0-KTIBD7PQEOQErdplpVlnSR) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package mono-traversable (mono-traversable-1.0.11.0-9AIHXGv32kQBo0LwrhozWh) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package http-api-data (http-api-data-0.4-31MrWM4bIQf7K9xPQI2zhN) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package aeson-compat (aeson-compat-0.3.9-JgHkZFFdsefEo0fRE1BENJ) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package aeson (aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8) requires unordered-containers-0.2.10.0-FDe5UkpgxZ9CkbSIsqesvq
      package aeson (aeson-1.4.2.0-HAaH5DufIri5HcMXqVkodf) requires uuid-types-1.0.3-84NDyF3oYa96Wxm0mc0adD
      package http-api-data (http-api-data-0.4-31MrWM4bIQf7K9xPQI2zhN) requires uuid-types-1.0.3-9OjFldfyri3IZn7piix6Wa
      package aeson (aeson-1.4.2.0-550CjlqvkfYL1i6HMjy2j8) requires uuid-types-1.0.3-9OjFldfyri3IZn7piix6Wa
      package x509-validation (x509-validation-1.6.11-C9T3eS55ZR2ERVM6vfwc7C) requires x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM
      package x509-system (x509-system-1.6.6-D8hTxshDcMkCSca41w8G6A) requires x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM
      package x509-store (x509-store-1.6.7-KXSG0KUjyVg6yR4pxD6Eq7) requires x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM
      package tls (tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF) requires x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM
      package connection (connection-0.2.8-F55dP3sRkEn4N9J3akKLyc) requires x509-1.7.5-35pY1SVK6PH9SHFfg6HeUM
      package x509-validation (x509-validation-1.6.11-5FbJIsB5wW7JY1wyVVOf8z) requires x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz
      package x509-system (x509-system-1.6.6-IAb6Hg7dJSQ4pf0GYRBQhl) requires x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz
      package x509-store (x509-store-1.6.7-KBi3LpzaV5M3ZTlotzeBEs) requires x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz
      package tls (tls-1.4.1-BCdgi0Bvl1zLSyHa7GI4Ot) requires x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz
      package connection (connection-0.2.8-JJLntdNVM9sGbb0XSCvX5E) requires x509-1.7.5-LjXHuSnwM6x2bSWMZJCUKz
      package x509-validation (x509-validation-1.6.11-5FbJIsB5wW7JY1wyVVOf8z) requires x509-store-1.6.7-KBi3LpzaV5M3ZTlotzeBEs
      package x509-system (x509-system-1.6.6-IAb6Hg7dJSQ4pf0GYRBQhl) requires x509-store-1.6.7-KBi3LpzaV5M3ZTlotzeBEs
      package tls (tls-1.4.1-BCdgi0Bvl1zLSyHa7GI4Ot) requires x509-store-1.6.7-KBi3LpzaV5M3ZTlotzeBEs
      package connection (connection-0.2.8-JJLntdNVM9sGbb0XSCvX5E) requires x509-store-1.6.7-KBi3LpzaV5M3ZTlotzeBEs
      package x509-validation (x509-validation-1.6.11-C9T3eS55ZR2ERVM6vfwc7C) requires x509-store-1.6.7-KXSG0KUjyVg6yR4pxD6Eq7
      package x509-system (x509-system-1.6.6-D8hTxshDcMkCSca41w8G6A) requires x509-store-1.6.7-KXSG0KUjyVg6yR4pxD6Eq7
      package tls (tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF) requires x509-store-1.6.7-KXSG0KUjyVg6yR4pxD6Eq7
      package connection (connection-0.2.8-F55dP3sRkEn4N9J3akKLyc) requires x509-store-1.6.7-KXSG0KUjyVg6yR4pxD6Eq7
      package connection (connection-0.2.8-F55dP3sRkEn4N9J3akKLyc) requires x509-system-1.6.6-D8hTxshDcMkCSca41w8G6A
      package connection (connection-0.2.8-JJLntdNVM9sGbb0XSCvX5E) requires x509-system-1.6.6-IAb6Hg7dJSQ4pf0GYRBQhl
      package tls (tls-1.4.1-BCdgi0Bvl1zLSyHa7GI4Ot) requires x509-validation-1.6.11-5FbJIsB5wW7JY1wyVVOf8z
      package connection (connection-0.2.8-JJLntdNVM9sGbb0XSCvX5E) requires x509-validation-1.6.11-5FbJIsB5wW7JY1wyVVOf8z
      package tls (tls-1.4.1-Iu1QDtQfUhxDU8IQ3ByqjF) requires x509-validation-1.6.11-C9T3eS55ZR2ERVM6vfwc7C
      package connection (connection-0.2.8-F55dP3sRkEn4N9J3akKLyc) requires x509-validation-1.6.11-C9T3eS55ZR2ERVM6vfwc7C
      package hpack (hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q) requires yaml-0.11.0.0-2n17LtaVUMc9gdGvw4uDoZ
      package cabal2nix (cabal2nix-2.14.4-44T1cm8MgphGEsqEZ0uHc7) requires yaml-0.11.0.0-2n17LtaVUMc9gdGvw4uDoZ
      package stack (stack-2.1.1.1-1LqRHAegNsE5dsDnDlSEZx) requires yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp
      package pantry-tmp (pantry-tmp-0.1.0.0-F6SZs48LjLn3zAWuRj8Ysd) requires yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp
      package hpack (hpack-0.31.2-JSWbGw6JmrHFBjVsbk4rAY) requires yaml-0.11.0.0-JYTVyi2dZhv15K9ibDNizp
```
This error is really weird though. Usually such errors happen with version mismatches, but in this case it's the same versions, but still different packages. I wonder if this has anything to do with the `new-build` stuff.
