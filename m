From: "aljce" <aljce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Persistant Postgresql linker error
Date: Sun, 14 Aug 2016 02:14:26 +0000
Message-ID: <17722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17722
X-GitHub-Login: aljce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to link a small haskell project using the package persistant-postgresql I get the following error:
``` sh
                                                                                                                                             ~/repos/website/server
these derivations will be built:
  /nix/store/fikcdq1s8k0q14mlx2g5n5kkwq4s5ajm-server-0.1.0.0.drv
building path(s) ‘/nix/store/964dlfsn2iw702mvfrk2gxrnq4bclhkl-server-0.1.0.0’
setupCompilerEnvironmentPhase
Build with /nix/store/7niw289kg7f0yns33bk18c30qn76sy0i-ghc-8.0.1.
unpacking sources
unpacking source archive /nix/store/p2pa1i1bn51y5wf3vp5zn8lkf340xbc7-server
source root is server
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-server-0.1.0.0.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-server-0.1.0.0.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/964dlfsn2iw702mvfrk2gxrnq4bclhkl-server-0.1.0.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-server-0.1.0.0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpa
th=/nix/store/964dlfsn2iw702mvfrk2gxrnq4bclhkl-server-0.1.0.0/lib/ghc-8.0.1/server-0.1.0.0 --enable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests --extra
-include-dirs=/nix/store/waz4p2569n6marpbcbfq8rm23jgf6167-postgresql-9.5.3/include --extra-lib-dirs=/nix/store/waz4p2569n6marpbcbfq8rm23jgf6167-postgresql-9.5.3/lib --extra-lib-dirs=/nix/store/prkr2ipkqgwnx62bgza0j41zzn8pbdxi-postgresql-9.5.3-lib/lib
 --extra-include-dirs=/nix/store/jkrvxjrgzs6f1kmj46sa6ccrxb4i170f-openssl-1.0.2h-dev/include --extra-lib-dirs=/nix/store/jkrvxjrgzs6f1kmj46sa6ccrxb4i170f-openssl-1.0.2h-dev/lib --extra-lib-dirs=/nix/store/ji0v5q02fzz950yzf9l4m452y0dm50wh-openssl-1.0.
2h/lib                                                                                                                                                                                                                                                   
Configuring server-0.1.0.0...
Dependency aeson -any: using aeson-0.11.2.0
Dependency base >=4.7 && <5: using base-4.9.0.0
Dependency monad-logger -any: using monad-logger-0.3.19
Dependency mtl -any: using mtl-2.2.1
Dependency persistent -any: using persistent-2.5
Dependency persistent-postgresql -any: using persistent-postgresql-2.5
Dependency persistent-template -any: using persistent-template-2.5.1.4
Dependency servant-server -any: using servant-server-0.7.1
Dependency server -any: using server-0.1.0.0
Dependency wai -any: using wai-3.2.1.1
Dependency warp -any: using warp-3.2.7
Using Cabal-1.24.0.0 compiled by ghc-8.0
Using compiler: ghc-8.0.1
Using install prefix:
/nix/store/964dlfsn2iw702mvfrk2gxrnq4bclhkl-server-0.1.0.0
Binaries installed in:
/nix/store/964dlfsn2iw702mvfrk2gxrnq4bclhkl-server-0.1.0.0/bin
Libraries installed in:
/nix/store/964dlfsn2iw702mvfrk2gxrnq4bclhkl-server-0.1.0.0/lib/ghc-8.0.1/server-0.1.0.0
Private binaries installed in:
/nix/store/964dlfsn2iw702mvfrk2gxrnq4bclhkl-server-0.1.0.0/libexec
Data files installed in:
/nix/store/964dlfsn2iw702mvfrk2gxrnq4bclhkl-server-0.1.0.0/share/x86_64-linux-ghc-8.0.1/server-0.1.0.0
Documentation installed in:
/nix/store/964dlfsn2iw702mvfrk2gxrnq4bclhkl-server-0.1.0.0/share/doc/x86_64-linux-ghc-8.0.1/server-0.1.0.0
Configuration files installed in:
/nix/store/964dlfsn2iw702mvfrk2gxrnq4bclhkl-server-0.1.0.0/etc
No alex found
Using ar found on system at:
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ar
No c2hs found
No cpphs found
Using gcc version 5.4.0 given by user at:
/nix/store/r8b456lwk0n1hinz92hwqsgb28c987b3-gcc-wrapper-5.4.0/bin/gcc
Using ghc version 8.0.1 found on system at:
/nix/store/7niw289kg7f0yns33bk18c30qn76sy0i-ghc-8.0.1/bin/ghc
Using ghc-pkg version 8.0.1 found on system at:
/nix/store/7niw289kg7f0yns33bk18c30qn76sy0i-ghc-8.0.1/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.17.2 found on system at:
/nix/store/7niw289kg7f0yns33bk18c30qn76sy0i-ghc-8.0.1/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/7niw289kg7f0yns33bk18c30qn76sy0i-ghc-8.0.1/bin/hpc
Using hsc2hs version 0.68 found on system at:
/nix/store/7niw289kg7f0yns33bk18c30qn76sy0i-ghc-8.0.1/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/19mfvxh6fpa1w38n4vxy0chp4yqs38mg-hscolour-1.24.1/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/r8b456lwk0n1hinz92hwqsgb28c987b3-gcc-wrapper-5.4.0/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using strip version 2.26 found on system at:
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/strip
Using tar found on system at:
/nix/store/pgfnwxr4ky923p82qyjf8mf8mr7m3hvs-gnutar-1.29/bin/tar
No uhc found
building
Building server-0.1.0.0...
Preprocessing library server-0.1.0.0...
[1 of 4] Compiling Types            ( src/Types.hs, dist/build/Types.o )
[2 of 4] Compiling Models           ( src/Models.hs, dist/build/Models.o )
[3 of 4] Compiling Api              ( src/Api.hs, dist/build/Api.o )
[4 of 4] Compiling App              ( src/App.hs, dist/build/App.o )
Preprocessing executable 'server' for server-0.1.0.0...
[1 of 1] Compiling Main             ( app/Main.hs, dist/build/server/server-tmp/Main.dyn_o )
Linking dist/build/server/server ...
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: warning: libssl.so.1.0.0, needed by /tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so, not found (try using -rpath or -rpath-
link)                                                                                                                                                                                                                                                    
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: warning: libcrypto.so.1.0.0, needed by /tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so, not found (try using -rpath or -rpa
th-link)                                                                                                                                                                                                                                                 
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `ENGINE_free'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `BIO_set_flags'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `BIO_clear_flags'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_set_verify'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_CIPHER_get_name'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `X509_STORE_set_flags'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_set_ex_data'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `X509_NAME_ENTRY_get_data'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_CTX_ctrl'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `ENGINE_init'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `CRYPTO_get_id_callback'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_load_error_strings'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_connect'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_new'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `sk_num'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `ASN1_STRING_data'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `sk_free'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `X509_NAME_get_index_by_NID'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_get_peer_certificate'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `X509_get_ext_d2i'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `ERR_get_error'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `BIO_new'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_CTX_use_certificate_chain_file'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_get_version'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `ENGINE_finish'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_set_bio'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSLv23_method'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_pending'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `X509_NAME_get_entry'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `CRYPTO_get_locking_callback'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_write'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_get_current_compression'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `CRYPTO_set_locking_callback'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `ERR_put_error'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `ERR_clear_error'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `ASN1_STRING_length'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `X509_STORE_load_locations'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_get_current_cipher'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `BIO_s_socket'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_CTX_load_verify_locations'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `ERR_reason_error_string'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `ENGINE_load_private_key'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_read'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_use_certificate_file'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `X509_get_subject_name'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_check_private_key'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `CRYPTO_set_id_callback'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_free'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `sk_value'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_CTX_get_cert_store'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `ENGINE_by_id'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_CTX_new'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_shutdown'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_use_PrivateKey_file'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_get_error'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_ctrl'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_library_init'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_use_PrivateKey'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `SSL_CIPHER_get_bits'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `X509_free'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `CRYPTO_num_locks'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `OPENSSL_config'
/tmp/nix-build-server-0.1.0.0.drv-0/server/dist/build/libHSserver-0.1.0.0-EdIuY4tWF3W5WsllBuXML2-ghc8.0.1.so: undefined reference to `BIO_int_ctrl'
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)
builder for ‘/nix/store/fikcdq1s8k0q14mlx2g5n5kkwq4s5ajm-server-0.1.0.0.drv’ failed with exit code 1
error: build of ‘/nix/store/fikcdq1s8k0q14mlx2g5n5kkwq4s5ajm-server-0.1.0.0.drv’ failed
```
with the default.nix as follows:
``` nix
{ nixpkgs ? import <nixpkgs> {}, compiler ? "ghc801" }:

let

  inherit (nixpkgs) pkgs;

  f = { mkDerivation, aeson, base, monad-logger, mtl, persistent
      , persistent-postgresql, persistent-template, servant-server
      , stdenv, wai, warp, postgresql, openssl
      }:
      mkDerivation {
        pname = "server";
        version = "0.1.0.0";
        src = ./.;
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
          aeson base mtl persistent persistent-postgresql persistent-template
          servant-server wai warp postgresql openssl
        ];
        executableHaskellDepends = [
          base monad-logger persistent-postgresql warp postgresql openssl
        ];
        testHaskellDepends = [ base ];
        homepage = "https://github.com/mckeankylej/server#readme";
        description = "Initial project template from stack";
        license = stdenv.lib.licenses.bsd3;
      };

  haskellPackages = pkgs.haskell.packages.${compiler};

  drv = haskellPackages.callPackage f {};

in

  if pkgs.lib.inNixShell then drv.env else drv
```
I honestly feel like I dont have a dependency stated but I cant figure out which one it is and no one on the irc seems to know.
### Steps to reproduce
``` sh
git clone https://github.com/mckeankylej/website.git
cd server
nix-build
```
## Technical details
- System: (16.09pre87355.a18abd2 (Flounder))
- Nix version: (nix-env (Nix) 1.11.2)
- Nixpkgs version: (16.09pre87355.a18abd2)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17722
