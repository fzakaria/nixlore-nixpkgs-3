From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get rid of gcc-cross-wrapper
Date: Mon, 19 Jun 2017 16:12:54 +0000
Message-ID: <26007.c309489208@nixpkgs.nixlore.dev>
In-Reply-To: <26007@nixpkgs.nixlore.dev>
References: <26007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26007#issuecomment-309489208
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lynx is failing because something requires wants dynamic linking?
```
configure:19231: checking for tgoto in -lncurses
configure:19258: armv6l-unknown-linux-gnueabihf-cc -o conftest -O2  -D_FILE_OFFSET_BITS=64  -D_GNU_SOURCE  -DLINUX  -I/nix/store/hhl0iwwy4r0c8iyg0xj0qslqgqzvd0g8-openssl-1.0.2l-armv6l-unknown-linux-gnueabihf-dev/include  conftest.c -lncurses  -L/nix/store/2fnl9xk81540zvpq4s436c9iihqbdixv-openssl-1.0.2l-armv6l-unknown-linux-gnueabihf/lib -lssl -lcrypto >&5
/nix/store/l28dg0fy9553i4cg9g41zs3f2wwcjnrb-armv6l-unknown-linux-gnueabihf-binutils-2.28/bin/armv6l-unknown-linux-gnueabihf-ld: warning: libdl.so.2, needed by /nix/store/2fnl9xk81540zvpq4s436c9iihqbdixv-openssl-1.0.2l-armv6l-unknown-linux-gnueabihf/lib/libssl.so, not found (try using -rpath or -rpath-link)
/nix/store/2fnl9xk81540zvpq4s436c9iihqbdixv-openssl-1.0.2l-armv6l-unknown-linux-gnueabihf/lib/libcrypto.so: undefined reference to `dladdr@GLIBC_2.4'
/nix/store/2fnl9xk81540zvpq4s436c9iihqbdixv-openssl-1.0.2l-armv6l-unknown-linux-gnueabihf/lib/libcrypto.so: undefined reference to `dlsym@GLIBC_2.4'
/nix/store/2fnl9xk81540zvpq4s436c9iihqbdixv-openssl-1.0.2l-armv6l-unknown-linux-gnueabihf/lib/libcrypto.so: undefined reference to `dlerror@GLIBC_2.4'
/nix/store/2fnl9xk81540zvpq4s436c9iihqbdixv-openssl-1.0.2l-armv6l-unknown-linux-gnueabihf/lib/libcrypto.so: undefined reference to `dlopen@GLIBC_2.4'
/nix/store/2fnl9xk81540zvpq4s436c9iihqbdixv-openssl-1.0.2l-armv6l-unknown-linux-gnueabihf/lib/libcrypto.so: undefined reference to `dlclose@GLIBC_2.4'
collect2: error: ld returned 1 exit status
configure:19261: $? = 1
configure: failed program was:
#line 19239 "configure"
#include "confdefs.h"

/* Override any gcc2 internal prototype to avoid an error.  */
#ifdef __cplusplus
extern "C"
#endif
/* We use char because int might match the return type of a gcc2
   builtin and then its argument prototype would still apply.  */
char tgoto ();
int
main ()
{
tgoto ();
  ;
  return 0;
}
configure:19278: result: no
```
