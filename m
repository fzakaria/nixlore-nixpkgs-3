From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat: init at 9
Date: Mon, 03 Jun 2019 09:11:42 +0000
Message-ID: <62314.c498177299@nixpkgs.nixlore.dev>
In-Reply-To: <62314@nixpkgs.nixlore.dev>
References: <62314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62314#issuecomment-498177299
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pretty annoying, it seems that on some runs, `gnat6` builds and on some runs, it fails with:
```
In file included from ../../gcc-6.5.0/gcc/ada/exit.c:42:0:
../../gcc-6.5.0/gcc/system.h:540:20: error: conflicting declaration of C function 'const char* strsignal(int)'
 extern const char *strsignal (int);
                    ^~~~~~~~~
In file included from /nix/store/x9hfv02kk0dmbvgza27cp4054pdcbpzc-gcc-7.4.0/include/c++/7.4.0/cstring:42:0,
                 from ../../gcc-6.5.0/gcc/system.h:235,
                 from ../../gcc-6.5.0/gcc/ada/exit.c:42:
/nix/store/z0wwgwjkzk5jvc00wiq21m68rmb5k08i-glibc-2.27-dev/include/string.h:446:14: note: previous declaration 'char* strsignal(int)'
 extern char *strsignal (int __sig) __THROW;
              ^~~~~~~~~
In file included from ../../gcc-6.5.0/gcc/system.h:685:0,
                 from ../../gcc-6.5.0/gcc/ada/exit.c:42:
../../gcc-6.5.0/gcc/../include/libiberty.h:112:14: error: ambiguating new declaration of 'char* basename(const char*)'
 extern char *basename (const char *) ATTRIBUTE_RETURNS_NONNULL ATTRIBUTE_NONNULL(1);
              ^~~~~~~~
In file included from /nix/store/x9hfv02kk0dmbvgza27cp4054pdcbpzc-gcc-7.4.0/include/c++/7.4.0/cstring:42:0,
                 from ../../gcc-6.5.0/gcc/system.h:235,
                 from ../../gcc-6.5.0/gcc/ada/exit.c:42:
/nix/store/z0wwgwjkzk5jvc00wiq21m68rmb5k08i-glibc-2.27-dev/include/string.h:483:26: note: old declaration 'const char* basename(const char*)'
 extern "C++" const char *basename (const char *__filename)
                          ^~~~~~~~
make[3]: *** [Makefile:1086: ada/exit.o] Error 1
```
