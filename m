From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.packages.lts-6_7.glib is broken
Date: Fri, 30 Sep 2016 01:45:16 +0000
Message-ID: <19095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19095
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested in NixOS 16.09.

```
Building glib-0.13.2.2...
Preprocessing library glib-0.13.2.2...
In file included from /nix/store/idwrh4bm5s4lnnb03d1j2b2rqg9x42h6-glibc-2.24-dev/include/stdio.h:938:0,
                 from dist/build/System/Glib/StoreValue_hsc_utils.c:3:
/nix/store/idwrh4bm5s4lnnb03d1j2b2rqg9x42h6-glibc-2.24-dev/include/bits/stdio2.h: In function ‘sprintf’:
/nix/store/idwrh4bm5s4lnnb03d1j2b2rqg9x42h6-glibc-2.24-dev/include/bits/stdio2.h:33:10: error: invalid use of ‘__builtin_va_arg_pack ()’
   return __builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,
          ^
/nix/store/idwrh4bm5s4lnnb03d1j2b2rqg9x42h6-glibc-2.24-dev/include/bits/stdio2.h: In function ‘snprintf’:
/nix/store/idwrh4bm5s4lnnb03d1j2b2rqg9x42h6-glibc-2.24-dev/include/bits/stdio2.h:64:10: error: invalid use of ‘__builtin_va_arg_pack ()’
   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
          ^
/nix/store/idwrh4bm5s4lnnb03d1j2b2rqg9x42h6-glibc-2.24-dev/include/bits/stdio2.h: In function ‘fprintf’:
/nix/store/idwrh4bm5s4lnnb03d1j2b2rqg9x42h6-glibc-2.24-dev/include/bits/stdio2.h:97:10: error: invalid use of ‘__builtin_va_arg_pack ()’
   return __fprintf_chk (__stream, __USE_FORTIFY_LEVEL - 1, __fmt,
          ^
/nix/store/idwrh4bm5s4lnnb03d1j2b2rqg9x42h6-glibc-2.24-dev/include/bits/stdio2.h: In function ‘printf’:
/nix/store/idwrh4bm5s4lnnb03d1j2b2rqg9x42h6-glibc-2.24-dev/include/bits/stdio2.h:104:10: error: invalid use of ‘__builtin_va_arg_pack ()’
   return __printf_chk (__USE_FORTIFY_LEVEL - 1, __fmt, __va_arg_pack ());
          ^
/nix/store/idwrh4bm5s4lnnb03d1j2b2rqg9x42h6-glibc-2.24-dev/include/bits/stdio2.h: In function ‘dprintf’:
/nix/store/idwrh4bm5s4lnnb03d1j2b2rqg9x42h6-glibc-2.24-dev/include/bits/stdio2.h:141:10: error: invalid use of ‘__builtin_va_arg_pack ()’
   return __dprintf_chk (__fd, __USE_FORTIFY_LEVEL - 1, __fmt,
          ^
compiling dist/build/System/Glib/StoreValue_hsc_utils.c failed (exit code 1)
command was: /nix/store/vkrfglhfmmnk84qidvvxb7pq3wf1mcn2-gcc-wrapper-5.4.0/bin/gcc -c dist/build/System/Glib/StoreValue_hsc_utils.c -o dist/build/System/Glib/StoreValue_hsc_utils.o -fno-stack-protector -D__GLASGOW_HASKELL__=710 -Dlinux_BUILD_OS=1 -Dx86_64_BUILD_ARCH=1 -Dlinux_HOST_OS=1 -Dx86_64_HOST_ARCH=1 -Idist/build/autogen -Idist/build -ISystem/Glib -I/nix/store/pircys69fa58vzmkwqxqm7h0jqj0rb6s-glib-2.48.2-dev/include -I/nix/store/mn9kqag3d24v6q41x747zd7n5qnalch7-zlib-1.2.8-dev/include -I/nix/store/5shnxb86qdg44dvbb3mbsvp63jkj4pm5-libffi-3.2.1-dev/include -I/nix/store/idwrh4bm5s4lnnb03d1j2b2rqg9x42h6-glibc-2.24-dev/include -I/nix/store/pircys69fa58vzmkwqxqm7h0jqj0rb6s-glib-2.48.2-dev/include/glib-2.0 -I/nix/store/jjllibpjpidb4r1amgc3q1760f3iwxqk-glib-2.48.2/lib/glib-2.0/include -U__BLOCKS__ -D__attribute__(A)= -DUSE_GCLOSURE_SIGNALS_IMPL -Idist/build/autogen -include dist/build/autogen/cabal_macros.h -I/nix/store/hdfx4k7gmxrxrgxdcs7pc9qr2s83wsab-ghc-7.10.3/lib/ghc-7.10.3/bytes_6VWy06pWzJq9evDvK2d4w6/include -I/nix/store/hdfx4k7gmxrxrgxdcs7pc9qr2s83wsab-ghc-7.10.3/lib/ghc-7.10.3/base_HQfYBxpPvuw8OunzQu6JGM/include -I/nix/store/xxkh28p76k1z1h3wzjwd5is1b94pwmas-gmp-6.1.1-dev/include -I/nix/store/hdfx4k7gmxrxrgxdcs7pc9qr2s83wsab-ghc-7.10.3/lib/ghc-7.10.3/integ_2aU3IZNMF9a7mQ0OzsZ0dS/include -I/nix/store/hdfx4k7gmxrxrgxdcs7pc9qr2s83wsab-ghc-7.10.3/lib/ghc-7.10.3/include -I/nix/store/hdfx4k7gmxrxrgxdcs7pc9qr2s83wsab-ghc-7.10.3/lib/ghc-7.10.3/include/
Failed to remove file dist/build/System/Glib/StoreValue_hsc_utils.o; error= dist/build/System/Glib/StoreValue_hsc_utils.o: removeLink: does not exist (No such file or directory)
builder for ‘/nix/store/kilg7zxz35cxkgxws0hnajl9ghd86qfi-glib-0.13.2.2.drv’ failed with exit code 1
error: build of ‘/nix/store/kilg7zxz35cxkgxws0hnajl9ghd86qfi-glib-0.13.2.2.drv’ failed
```

I haven't tested many other versions yet, but LTS 7.0 does work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19095
