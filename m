From: "stakeada" <stakeada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libpthread.so.0: error adding symbols: DSO missing from command line
Date: Tue, 29 Oct 2019 23:35:29 +0000
Message-ID: <72277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72277
X-GitHub-Login: stakeada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When updating the system to 19.09 (from 19.03) I'm getting the following issue:
```
RE -lperl -L/nix/store/gvjxf15fkkqj37sgz33rdqpdp22c1h82-python-2.7.17/lib -lpython2.7   -Wl,-
rpath,/nix/store/vw2mzxala701i154nf1wxzrg74ip1s30-ruby-2.6.5/lib -L/nix/store/vw2mzxala701i154nf1wxzrg74ip1s30-ruby-2.6.5/lib -lruby -lm                                                                                           
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -Wall -I.. -I./src/sss_client -I./src -I. -I/nix/store/hbkchxsgqijjwhn48h0q4q7mjcsvk3ir-popt-1.16/include -I/nix/store/pb5dcad0805f8z9nrg9rxrgrwznxpp5d-talloc-2.1.14/include -I/nix/store/n4cjizmbfvj1c18i0ysp26cq55c1arf9-tdb-1.3.16/include -I/nix/store/pb5dcad0805f8z9nrg9rxrgrwznxpp5d-talloc-2.1.14/include -I/nix/store/ixyhqy57gs2vj0sifk2yggab9haz19qb-tevent-0.9.37/include -I/nix/store/pb5dcad0805f8z9nrg9rxrgrwznxpp5d-talloc-2.1.14/include -I/nix/store/x5zb94w4l161pabnhrwpx7nmfgh7m9mx-ldb-1.3.3-dev/include -I/nix/store/xm8ghmmg2rkr0gbyc8bfappgcg4z0wlw-dbus-1.12.16-dev/include/dbus-1.0 -I/nix/store/y0z1i8zcd4swkn7ys4s47j8iz48nh4bc-dbus-1.12.16-lib/lib/dbus-1.0/include -I/nix/store/rb7cs8r45g0a0i3qby2k3g4mnzi4np0h-pcre-8.43-dev/include -I/nix/store/08adnc0qhb940099xj269fqpn8kphkjl-ding-libs-0.6.1/include -I/nix/store/08adnc0qhb940099xj269fqpn8kphkjl-ding-libs-0.6.1/include -I/nix/store/8vs40m27ykz1iwmmikp04y8k6x9pb9ql-libnl-3.4.0-dev/include/libnl3 -I/nix/store/djhhjrpmw4vzzij7qka86zrqmwbsaqjj-glib-2.60.7-dev/include/glib-2.0 -I/nix/store/mvldh5v35cnlr0b2132pzpcr2s7qw69w-glib-2.60.7/lib/glib-2.0/include -I/nix/store/6wrczicbzmnmn6p3rzx630glapqlpl2l-systemd-243-dev/include -DLIBDIR=\"/nix/store/7v87swihba2kspxfpkp7achd7l8k4rc1-sssd-1.16.4/lib\" -DVARDIR=\"/var\" -DSSS_STATEDIR=\"/var/lib/sss\" -DSYSCONFDIR=\"/etc\" -DSHLIBEXT=\"\" -DSSSDDATADIR=\"/nix/store/7v87swihba2kspxfpkp7achd7l8k4rc1-sssd-1.16.4/share/sssd\" -DSSSD_LIBEXEC_PATH=\"/nix/store/7v87swihba2kspxfpkp7achd7l8k4rc1-sssd-1.16.4/libexec/sssd\" -DSSSD_CONF_DIR=\"/etc/sssd\"
-DSSS_NSS_MCACHE_DIR=\"/var/lib/sss/mc\" -DSSS_NSS_SOCKET_NAME=\"/var/lib/sss/pipes/nss\" -DSSS_PAM_SOCKET_NAME=\"/var/lib/sss/pipes/pam\" -DSSS_PAC_SOCKET_NAME=\"/var/lib/sss/pipes/pac\" -DSSS_PAM_PRIV_SOCKET_NAME=\"/var/lib/sss/pipes/private/pam\" -DSSS_SEC_SOCKET_NAME=\"/var/run/secrets.socket\" -DSSS_SUDO_SOCKET_NAME=\"/var/lib/sss/pipes/sudo\" -DSSS_AUTOFS_SOCKET_NAME=\"/var/lib/sss/pipes/autofs\" -DSSS_SSH_SOCKET_NAME=\"/var/lib/sss/pipes/ssh\" -DLOCALEDIR=\"/nix/store/7v87swihba2kspxfpkp7achd7l8k4rc1-sssd-1.16.4/share/locale\" -DBASE_FILE_STEM=\"libsss_util_la-sss_ssh\" -Wall -Wshadow -Wstrict-prototypes -Wpointer-arith -Wcast-qual -Wcast-align -Wwrite-strings -Wundef -Werror-implicit-function-declaration -Winit-self -Wmissing-include-dirs -fno-strict-aliasing -std=gnu99 -I/nix/store/6wrczicbzmnmn6p3rzx630glapqlpl2l-systemd-243-dev/include -g -O2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -c src/util/sss_ssh.c  -fPIC
-DPIC -o src/util/.libs/libsss_util_la-sss_ssh.o
/nix/store/q354712mnkw3ky8b5crj7ir7dyv29ylj-binutils-2.31.1/bin/ld: objects/if_perl.o: undefined reference to symbol 'pthread_getspecific@@GLIBC_2.2.5'
/nix/store/q354712mnkw3ky8b5crj7ir7dyv29ylj-binutils-2.31.1/bin/ld: /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libpthread.so.0: error adding symbols: DSO missing from command line                                                                                                                            
collect2: error: ld returned 1 exit status
link.sh: Linking failed
make[1]: *** [Makefile:2051: vim] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:29: first] Error 2
builder for '/nix/store/b3jiyqwr1za61l052cnypwfmqna6h468-vim_configurable-8.1.1967.drv' failed with exit code 2
cannot build derivation '/nix/store/gpi56jcx2i8804nbpy4mi9zycipzmqgi-cron-4.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nllrx5k823l0kh420yh1s40pw3skx73j-fcron-3.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6842c288vzjisfmgj4vq8h7ds9xg88iz-fcron.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yjv0q7isshjbx52j0sfpfjwkg7varszn-system-path.drv': 1 dependencies couldn't be built
```

**To Reproduce**
Steps to reproduce the behavior:
1. nix-channel --add https://nixos.org/channels/nixos-19.09 nixos
2. nixos-rebuild switch --upgrade


**Expected behavior**
The system should be upgraded without any issues.

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.72, NixOS, 19.03.173612.9d55c1430af (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09.976.c75de8bc12c"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72277
