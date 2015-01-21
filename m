From: "nomosyn" <nomosyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building mongodb-2.6.6 fails on OS X
Date: Wed, 21 Jan 2015 10:20:14 +0000
Message-ID: <5885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5885
X-GitHub-Login: nomosyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![capture d ecran 2015-01-21 a 11 16 12](https://cloud.githubusercontent.com/assets/2693150/5834563/5f5b3768-a15f-11e4-8ab9-602ecd38c824.png)

```
$ nix-env --version
nix-env (Nix) 1.8
$ nix-env -i mongodb-2.6.6
```

Gives:

```
... LOTS OF STUFF BEFORE ...
make[4]: Entering directory `/private/var/folders/m2/57v_0k5n2fj4wsrn72_pptn40000gn/T/nix-build-gettext-0.18.2.drv-0/gettext-0.18.2/gettext-runtime/gnulib-lib'
building all-recursive
make[5]: Entering directory `/private/var/folders/m2/57v_0k5n2fj4wsrn72_pptn40000gn/T/nix-build-gettext-0.18.2.drv-0/gettext-0.18.2/gettext-runtime/gnulib-lib'
building allocator.o
cc -DHAVE_CONFIG_H -DEXEEXT=\"\" -I. -I..  -I../intl -I../intl -DDEPENDS_ON_LIBICONV=1 -DDEPENDS_ON_LIBINTL=1   -D_FORTIFY_SOURCE=0 -c -o allocator.o allocator.c
building areadlink.o
cc -DHAVE_CONFIG_H -DEXEEXT=\"\" -I. -I..  -I../intl -I../intl -DDEPENDS_ON_LIBICONV=1 -DDEPENDS_ON_LIBINTL=1   -D_FORTIFY_SOURCE=0 -c -o areadlink.o areadlink.c
building basename.o
cc -DHAVE_CONFIG_H -DEXEEXT=\"\" -I. -I..  -I../intl -I../intl -DDEPENDS_ON_LIBICONV=1 -DDEPENDS_ON_LIBINTL=1   -D_FORTIFY_SOURCE=0 -c -o basename.o basename.c
building c-ctype.o
cc -DHAVE_CONFIG_H -DEXEEXT=\"\" -I. -I..  -I../intl -I../intl -DDEPENDS_ON_LIBICONV=1 -DDEPENDS_ON_LIBINTL=1   -D_FORTIFY_SOURCE=0 -c -o c-ctype.o c-ctype.c
building c-strcasecmp.o
cc -DHAVE_CONFIG_H -DEXEEXT=\"\" -I. -I..  -I../intl -I../intl -DDEPENDS_ON_LIBICONV=1 -DDEPENDS_ON_LIBINTL=1   -D_FORTIFY_SOURCE=0 -c -o c-strcasecmp.o c-strcasecmp.c
building c-strncasecmp.o
cc -DHAVE_CONFIG_H -DEXEEXT=\"\" -I. -I..  -I../intl -I../intl -DDEPENDS_ON_LIBICONV=1 -DDEPENDS_ON_LIBINTL=1   -D_FORTIFY_SOURCE=0 -c -o c-strncasecmp.o c-strncasecmp.c
building careadlinkat.o
cc -DHAVE_CONFIG_H -DEXEEXT=\"\" -I. -I..  -I../intl -I../intl -DDEPENDS_ON_LIBICONV=1 -DDEPENDS_ON_LIBINTL=1   -D_FORTIFY_SOURCE=0 -c -o careadlinkat.o careadlinkat.c
building closeout.o
areadlink.c:38:24: error: use of undeclared identifier 'AT_FDCWD'
  return careadlinkat (AT_FDCWD, filename, NULL, 0, NULL, careadlinkatcwd);
                       ^
1 error generated.
make[5]: *** [areadlink.o] Error 1
make[5]: *** Waiting for unfinished jobs....
careadlinkat.c:51:13: error: use of undeclared identifier 'AT_FDCWD'
  if (fd != AT_FDCWD)
            ^
1 error generated.
make[5]: *** [careadlinkat.o] Error 1
make[5]: Leaving directory `/private/var/folders/m2/57v_0k5n2fj4wsrn72_pptn40000gn/T/nix-build-gettext-0.18.2.drv-0/gettext-0.18.2/gettext-runtime/gnulib-lib'
make[4]: *** [all-recursive] Error 1
make[4]: Leaving directory `/private/var/folders/m2/57v_0k5n2fj4wsrn72_pptn40000gn/T/nix-build-gettext-0.18.2.drv-0/gettext-0.18.2/gettext-runtime/gnulib-lib'
make[3]: *** [all] Error 2
make[3]: Leaving directory `/private/var/folders/m2/57v_0k5n2fj4wsrn72_pptn40000gn/T/nix-build-gettext-0.18.2.drv-0/gettext-0.18.2/gettext-runtime/gnulib-lib'
make[2]: *** [all-recursive] Error 1
make[2]: Leaving directory `/private/var/folders/m2/57v_0k5n2fj4wsrn72_pptn40000gn/T/nix-build-gettext-0.18.2.drv-0/gettext-0.18.2/gettext-runtime'
make[1]: *** [all] Error 2
make[1]: Leaving directory `/private/var/folders/m2/57v_0k5n2fj4wsrn72_pptn40000gn/T/nix-build-gettext-0.18.2.drv-0/gettext-0.18.2/gettext-runtime'
make: *** [all-recursive] Error 1
builder for ‘/nix/store/fc22jk19v411pdsmampcs3ji0i9vqz6j-gettext-0.18.2.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/j2gzjs6frkfidm2gqivq14ydhd37f52m-cyrus-sasl-2.1.26-without-kerberos.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/g8f46xh03cipmd3jv8d2p2rhl5vs0yzm-hook.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/7jhv14krhi5jsvi7la1czcj1vqn6yrhp-libxml2-2.9.2.tar.gz’
cannot build derivation ‘/nix/store/6smjrw85bq3326xm3vn4x69wpp4nb4jx-sharutils-4.11.1.drv’: 1 dependencies couldn't be built
killing process 28352
cannot build derivation ‘/nix/store/iw0dj9jlfxqnyg3a3vgnbxb8iik63ih6-mongodb-2.6.6.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/iw0dj9jlfxqnyg3a3vgnbxb8iik63ih6-mongodb-2.6.6.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5885
