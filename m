From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot cross-build perl for Android
Date: Sun, 24 Feb 2019 02:12:34 +0000
Message-ID: <56274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56274
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Another step towards building stuff on android.

### Steps to reproduce

Building on https://github.com/NixOS/nixpkgs/pull/56272/commits/aa33e876ba7740ae67ad1a44e977c1a59beea264 (which is `master` + #56272), running
```
nix-build -A pkgsCross.aarch64-android-prebuilt.perl
```
yields
```
…
cp -f op.c opmini.c
gcc -DPERL_CORE -DUSE_CROSS_COMPILE -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -fwrapv -fno-strict-aliasing -DPERL_EXTERNAL_GLOB -c -o opmini.host.o opmini.c
cp -f perl.c perlmini.c
gcc -DPERL_CORE -DUSE_CROSS_COMPILE -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -fwrapv -fno-strict-aliasing -DPERL_IS_MINIPERL -c -o perlmini.host.o perlmini.c
gcc  -o miniperl miniperlmain.host.o av.host.o scope.host.o doop.host.o doio.host.o dump.host.o gv.host.o hv.host.o mg.host.o reentr.host.o mro_core.host.o perly.host.o pp.host.o pp_hot.host.o pp_ctl.host.o pp_sys.host.o regcomp.host.o regexec.host.o utf8.host.o sv.host.o taint.host.o toke.host.o util.host.o deb.host.o run.host.o universal.host.o pad.host.o globals.host.o keywords.host.o perlio.host.o perlapi.host.o numeric.host.o mathoms.host.o locale.host.o pp_pack.host.o pp_sort.host.o caretx.host.o dquote.host.o time64.host.o opmini.host.o perlmini.host.o -lm -lcrypt -ldl
./miniperl_top make_patchnum.pl
Updating 'git_version.h' and 'lib/Config_git.pl'
./miniperl_top configpm
written lib/Config.pod
updated lib/Config.pm
updated lib/Config_heavy.pl
cp -f ext/re/re.pm lib/re.pm
sh cflags.SH
cflags.SH: cc       = aarch64-unknown-linux-android-gcc
cflags.SH: ccflags  = -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64
cflags.SH: stdflags =
cflags.SH: optimize =
cflags.SH: warn     =  -Wall
Extracting cflags (with variable substitutions)
cd dist/lib/ && ../../miniperl_top -I../../lib Makefile.PL \
 PERL_CORE=1 LIBPERL_A=libperl.so PERL="../../miniperl_top"
Generating a Unix-style Makefile
Writing Makefile for lib
make -C dist/lib/ all PERL_CORE=1 LIBPERL=libperl.so
make[1]: Entering directory '/tmp/nix-build-perl-5.28.1-aarch64-unknown-linux-android.drv-0/perl-5.28.1/dist/lib'
"../../miniperl_top" "-I/tmp/nix-build-perl-5.28.1-aarch64-unknown-linux-android.drv-0/perl-5.28.1/dist/lib/../../lib" lib_pm.PL lib.pm
Extracting lib.pm (with variable substitutions)
cp lib.pm /tmp/nix-build-perl-5.28.1-aarch64-unknown-linux-android.drv-0/perl-5.28.1/dist/lib/../../lib/lib.pm
Manifying 1 pod document
make[1]: Leaving directory '/tmp/nix-build-perl-5.28.1-aarch64-unknown-linux-android.drv-0/perl-5.28.1/dist/lib'
cp -f dist/ExtUtils-ParseXS/lib/ExtUtils/xsubpp lib/ExtUtils/xsubpp
cd ext/DynaLoader/ && ../../miniperl_top -I../../lib Makefile.PL \
 INSTALLDIRS=perl INSTALLMAN1DIR=none INSTALLMAN3DIR=none \
 PERL_CORE=1 LIBPERL_A=libperl.so PERL="../../miniperl_top"
Generating a Unix-style Makefile
Writing Makefile for DynaLoader
make -C ext/DynaLoader/ all PERL_CORE=1 LIBPERL=libperl.so LINKTYPE=static static
make[1]: Entering directory '/tmp/nix-build-perl-5.28.1-aarch64-unknown-linux-android.drv-0/perl-5.28.1/ext/DynaLoader'
"../../miniperl_top" "-I/tmp/nix-build-perl-5.28.1-aarch64-unknown-linux-android.drv-0/perl-5.28.1/ext/DynaLoader/../../lib" DynaLoader_pm.PL DynaLoader.pm
cp DynaLoader.pm /tmp/nix-build-perl-5.28.1-aarch64-unknown-linux-android.drv-0/perl-5.28.1/ext/DynaLoader/../../lib/DynaLoader.pm
rm -f DynaLoader.xs
cp dl_dlopen.xs DynaLoader.xs
"../../miniperl_top" "-I/tmp/nix-build-perl-5.28.1-aarch64-unknown-linux-android.drv-0/perl-5.28.1/ext/DynaLoader/../../lib" "/tmp/nix-build-perl-5.28.1-aarch64-unknown-linux-android.drv-0/perl-5.28.1/ext/DynaLoader/../../lib/ExtUtils/xsubpp" -noprototypes -typemap '/tmp/nix-build-perl-5.28.1-aarch64-unknown-linux-android.drv-0/perl-5.28.1/ext/DynaLoader/../../lib/ExtUtils/typemap'  DynaLoader.xs > DynaLoader.xsc
mv DynaLoader.xsc DynaLoader.c
aarch64-unknown-linux-android-gcc -c   -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64    -DVERSION=\"1.45\" -DXS_VERSION=\"1.45\" -fPIC -Wno-unused-function "-I../.."  -DLIBC="" DynaLoader.c
In file included from DynaLoader.xs:124:
In file included from ../../perl.h:723:
/nix/store/x8js19v91imqyjxgfh4xizam8i7kzwqq-bionic-prebuilt/include/xlocale.h:36:28: error: typedef redefinition with different types ('struct __locale_t *' vs '__locale_t' (aka 'struct __locale_struct *'))
typedef struct __locale_t* locale_t;
                           ^
/usr/include/bits/types/locale_t.h:24:20: note: previous definition is here
typedef __locale_t locale_t;
                   ^
In file included from DynaLoader.xs:124:
In file included from ../../perl.h:5319:
../../perlvars.h:38:22: error: unknown type name 'perl_mutex'
PERLVAR(G, op_mutex,    perl_mutex)     /* Mutex for op refcounting */
                        ^
../../perlvars.h:45:21: error: unknown type name 'perl_key'
PERLVAR(G, thr_key,     perl_key)       /* key to retrieve per-thread struct */
                        ^
../../perlvars.h:88:26: error: unknown type name 'perl_mutex'
PERLVAR(G, perlio_mutex, perl_mutex)    /* Mutex for perlio fd refcounts */
                         ^
../../perlvars.h:101:25: error: unknown type name 'perl_mutex'
PERLVAR(G, hints_mutex, perl_mutex)    /* Mutex for refcounted he refcounting */
                        ^
../../perlvars.h:103:26: error: unknown type name 'perl_mutex'
PERLVAR(G, locale_mutex, perl_mutex)   /* Mutex for setlocale() changing */
                         ^
../../perlvars.h:106:30: error: unknown type name 'perl_mutex'
PERLVAR(G, lc_numeric_mutex, perl_mutex)   /* Mutex for switching LC_NUMERIC */
                             ^
../../perlvars.h:151:25: error: unknown type name 'perl_mutex'
PERLVAR(G, check_mutex, perl_mutex)     /* Mutex for PL_check */
                        ^
../../perlvars.h:171:26: error: unknown type name 'perl_mutex'
PERLVAR(G, my_ctx_mutex, perl_mutex)
                         ^
../../perlvars.h:237:34: error: unknown type name 'perl_mutex'
PERLVAR(G, keyword_plugin_mutex, perl_mutex)   /* Mutex for PL_keyword_plugin */
                                 ^
../../perlvars.h:245:30: error: unknown type name 'perl_mutex'
PERLVAR(G, dollarzero_mutex, perl_mutex) /* Modifying $0 */
                             ^
11 errors generated.
make[1]: *** [Makefile:368: DynaLoader.o] Error 1
make[1]: Leaving directory '/tmp/nix-build-perl-5.28.1-aarch64-unknown-linux-android.drv-0/perl-5.28.1/ext/DynaLoader'
make: *** [Makefile:222: ext/DynaLoader/pm_to_blib] Error 2
builder for '/nix/store/0qqgqz19y2lc3bry3b93xs83g10r4k19-perl-5.28.1-aarch64-unknown-linux-android.drv' failed with exit code 2
error: build of '/nix/store/0qqgqz19y2lc3bry3b93xs83g10r4k19-perl-5.28.1-aarch64-unknown-linux-android.drv' failed
```

@matthewbauer this might be of interest to you.

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0-2-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
find: '/nix/var/nix/profiles/per-user': No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56274
