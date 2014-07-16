From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC Static linking does not work
Date: Wed, 16 Jul 2014 07:32:01 +0000
Message-ID: <3193.c49132529@nixpkgs.nixlore.dev>
In-Reply-To: <3193@nixpkgs.nixlore.dev>
References: <3193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3193#issuecomment-49132529
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, I got a simple example working, however when trying to statically compile a more complicated example:

``` shell
/nix/store/bzvdg7g74rkw7p3zw3mqpp7ynnq4mxf1-binutils-2.23.1/bin/ld: cannot find -lpcre
/nix/store/bzvdg7g74rkw7p3zw3mqpp7ynnq4mxf1-binutils-2.23.1/bin/ld: cannot find -lmysqlclient
/nix/store/bzvdg7g74rkw7p3zw3mqpp7ynnq4mxf1-binutils-2.23.1/bin/ld: cannot find -lssl
/nix/store/bzvdg7g74rkw7p3zw3mqpp7ynnq4mxf1-binutils-2.23.1/bin/ld: cannot find -lcrypto
/nix/store/hb92nfw5iapmrgy7c12h04vhp6yqb85b-ghc-7.8.3/lib/ghc-7.8.3/rts-1.0/libHSrts.a(Linker.o): In function `internal_dlopen':
Linker.c:(.text+0x5c): warning: Using 'dlopen' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
/nix/store/hb92nfw5iapmrgy7c12h04vhp6yqb85b-ghc-7.8.3/lib/ghc-7.8.3/unix-2.7.0.1/libHSunix-2.7.0.1.a(HsUnix.o): In function `__hsunix_getpwent':
HsUnix.c:(.text+0xb1): warning: Using 'getpwent' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
/nix/store/hb92nfw5iapmrgy7c12h04vhp6yqb85b-ghc-7.8.3/lib/ghc-7.8.3/unix-2.7.0.1/libHSunix-2.7.0.1.a(HsUnix.o): In function `__hsunix_getpwnam_r':
HsUnix.c:(.text+0xc1): warning: Using 'getpwnam_r' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
/nix/store/hb92nfw5iapmrgy7c12h04vhp6yqb85b-ghc-7.8.3/lib/ghc-7.8.3/unix-2.7.0.1/libHSunix-2.7.0.1.a(HsUnix.o): In function `__hsunix_getpwuid_r':
HsUnix.c:(.text+0xd1): warning: Using 'getpwuid_r' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
/nix/store/zg76yaqw5jyqfpj87ndkyl8swsdw3bmg-haskell-network-ghc7.8.3-2.5.0.0-shared/lib/ghc-7.8.3/network-2.5.0.0/libHSnetwork-2.5.0.0.a(HsNet.o): In function `hsnet_getaddrinfo':
(.text+0x21): warning: Using 'getaddrinfo' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
/nix/store/zg76yaqw5jyqfpj87ndkyl8swsdw3bmg-haskell-network-ghc7.8.3-2.5.0.0-shared/lib/ghc-7.8.3/network-2.5.0.0/libHSnetwork-2.5.0.0.a(BSD__266.o):(.text+0x7f): warning: Using 'gethostbyname' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
/nix/store/zg76yaqw5jyqfpj87ndkyl8swsdw3bmg-haskell-network-ghc7.8.3-2.5.0.0-shared/lib/ghc-7.8.3/network-2.5.0.0/libHSnetwork-2.5.0.0.a(BSD__248.o): In function `c1q6p_info':
(.text+0xbd): warning: Using 'getprotobyname' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
/nix/store/zg76yaqw5jyqfpj87ndkyl8swsdw3bmg-haskell-network-ghc7.8.3-2.5.0.0-shared/lib/ghc-7.8.3/network-2.5.0.0/libHSnetwork-2.5.0.0.a(BSD__231.o): In function `c1pYC_info':
(.text+0xb2): warning: Using 'getservbyname' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
collect2: error: ld returned 1 exit status
```

I'm guessing I need to have the following libraries: pcre, mysqlclient, ssl, crypto
