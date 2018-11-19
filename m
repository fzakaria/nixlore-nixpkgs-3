From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nspr doesn't cross compile
Date: Mon, 19 Nov 2018 01:17:43 +0000
Message-ID: <50656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50656
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
these derivations will be built:
  /nix/store/5w5fin25vfmaqnigpma028d1bj5mvfzy-nspr-4.19-armv7l-unknown-linux-gnueabihf.drv
building '/nix/store/5w5fin25vfmaqnigpma028d1bj5mvfzy-nspr-4.19-armv7l-unknown-linux-gnueabihf.drv'...
unpacking sources
unpacking source archive /nix/store/k28w13qnpm62gnjrxd6lf44bifwkc6f2-nspr-4.19.tar.gz
source root is nspr-4.19
setting SOURCE_DATE_EPOCH to timestamp 1520265028 of file nspr-4.19/nspr/tools/tail.c
patching sources
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./nspr/build/autoconf/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./nspr/build/autoconf/config.guess
configuring
configure flags: --disable-static --prefix=/nix/store/qs80iga6gyp440075xkayd2mkrblkzii-nspr-4.19-armv7l-unknown-linux-gnueabihf --bindir=/nix/store/ydlww66iggxbq3wv556ymdqmgznp2jyb-nspr-4.19-armv7l-unknown-linux-gnueabihf-dev/bin --sbindir=/nix/store/ydlww66iggxbq3wv556ymdqmgznp2jyb-nspr-4.19-armv7l-unknown-linux-gnueabihf-dev/sbin --includedir=/nix/store/ydlww66iggxbq3wv556ymdqmgznp2jyb-nspr-4.19-armv7l-unknown-linux-gnueabihf-dev/include --oldincludedir=/nix/store/ydlww66iggxbq3wv556ymdqmgznp2jyb-nspr-4.19-armv7l-unknown-linux-gnueabihf-dev/include --mandir=/nix/store/ydlww66iggxbq3wv556ymdqmgznp2jyb-nspr-4.19-armv7l-unknown-
linux-gnueabihf-dev/share/man --infodir=/nix/store/ydlww66iggxbq3wv556ymdqmgznp2jyb-nspr-4.19-armv7l-unknown-linux-gnueabihf-dev/share/info --docdir=/nix/store/qs80iga6gyp440075xkayd2mkrblkzii-nspr-4.19-armv7l-unknown-linux-gnueabihf/share/doc/ --libdir=/nix/store/qs80iga6gyp440075xkayd2mkrblkzii-nspr-4.19-armv7l-unknown-linux-gnueabihf/lib --libexecdir=/nix/store/qs80iga6gyp440075xkayd2mkrblkzii-nspr-4.19-armv7l-unknown-linux-gnueabihf/libexec --localedir=/nix/store/qs80iga6gyp440075xkayd2mkrblkzii-nspr-4.19-armv7l-unknown-linux-gnueabihf/share/locale --enable-optimize --disable-debug --build=x86_64-unknown-linux-gnu --host=ar
mv7l-unknown-linux-gnueabihf
configure: WARNING: unrecognized options: --disable-static
checking build system type... x86_64-unknown-linux-gnu
checking host system type... armv7l-unknown-linux-gnueabihf
checking target system type... armv7l-unknown-linux-gnueabihf
checking for whoami... /nix/store/wm8va53fh5158ipi0ic9gir64hrvqv1z-coreutils-8.29/bin/whoami
checking for armv7l-unknown-linux-gnueabihf-gcc... armv7l-unknown-linux-gnueabihf-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether armv7l-unknown-linux-gnueabihf-gcc accepts -g... yes
checking for armv7l-unknown-linux-gnueabihf-gcc option to accept ISO C89... none needed
checking for armv7l-unknown-linux-gnueabihf-ranlib... armv7l-unknown-linux-gnueabihf-ranlib
checking for as... no
checking for ar... no
checking for ld... no
checking for link... /nix/store/wm8va53fh5158ipi0ic9gir64hrvqv1z-coreutils-8.29/bin/link
checking for strip... no
checking for windres... no
checking how to run the C preprocessor... armv7l-unknown-linux-gnueabihf-gcc -E
checking for gcc -pipe support... no
checking for pragma diagnostic... no
checking whether C compiler supports -fprofile-generate... yes
checking for visibility(hidden) attribute... yes
checking for visibility pragma support... yes
checking for perl5... no
checking for perl... no
checking for dlopen in -ldl... yes
checking dlfcn.h usability... yes
checking dlfcn.h presence... yes
checking for dlfcn.h... yes
checking whether armv7l-unknown-linux-gnueabihf-gcc needs -traditional... no
checking for dladdr... yes
checking for gettid... no
checking for lchown... yes
checking for setpriority... yes
checking for strerror... yes
checking for syscall... yes
checking for secure_getenv... yes
checking for __secure_getenv... no
checking for pthread_create in -lpthreads... no
checking for pthread_create in -lpthread... yes
checking whether armv7l-unknown-linux-gnueabihf-gcc accepts -pthread... yes
configure: creating ./config.status
config.status: creating Makefile
config.status: creating config/Makefile
config.status: creating config/autoconf.mk
config.status: creating config/nsprincl.mk
config.status: creating config/nsprincl.sh
config.status: creating config/nspr-config
config.status: creating config/nspr.pc
config.status: creating lib/Makefile
config.status: creating lib/ds/Makefile
config.status: creating lib/libc/Makefile
config.status: creating lib/libc/include/Makefile
config.status: creating lib/libc/src/Makefile
config.status: creating lib/tests/Makefile
config.status: creating pkg/Makefile
config.status: creating pr/Makefile
config.status: creating pr/include/Makefile
config.status: creating pr/include/md/Makefile
config.status: creating pr/include/obsolete/Makefile
config.status: creating pr/include/private/Makefile
config.status: creating pr/src/Makefile
config.status: creating pr/src/io/Makefile
config.status: creating pr/src/linking/Makefile
config.status: creating pr/src/malloc/Makefile
config.status: creating pr/src/md/Makefile
config.status: creating pr/src/md/unix/Makefile
config.status: creating pr/src/memory/Makefile
config.status: creating pr/src/misc/Makefile
config.status: creating pr/src/threads/Makefile
config.status: creating pr/tests/Makefile
config.status: creating pr/tests/dll/Makefile
config.status: creating pkg/linux/Makefile
config.status: creating pr/src/pthreads/Makefile
config.status: executing default commands
configure: WARNING: unrecognized options: --disable-static
building
build flags: -j4 -l4 SHELL=/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash
make -C config export
make[1]: Entering directory '/tmp/nix-build-nspr-4.19-armv7l-unknown-linux-gnueabihf.drv-8/nspr-4.19/nspr/config'
armv7l-unknown-linux-gnueabihf-gcc -o now.o -c -DXP_UNIX now.c
armv7l-unknown-linux-gnueabihf-gcc  now.o   -o now
armv7l-unknown-linux-gnueabihf-gcc -o nsinstall.o -c -DXP_UNIX nsinstall.c
armv7l-unknown-linux-gnueabihf-gcc  nsinstall.o   -o nsinstall
rm -f nfspwd; cp nfspwd.pl nfspwd; chmod +x nfspwd
rm -f ../dist/bin/nspr-config
make[1]: Leaving directory '/tmp/nix-build-nspr-4.19-armv7l-unknown-linux-gnueabihf.drv-8/nspr-4.19/nspr/config'
make -C pr export
make[1]: Entering directory '/tmp/nix-build-nspr-4.19-armv7l-unknown-linux-gnueabihf.drv-8/nspr-4.19/nspr/pr'
make -C include export
make[2]: Entering directory '/tmp/nix-build-nspr-4.19-armv7l-unknown-linux-gnueabihf.drv-8/nspr-4.19/nspr/pr/include'
make -C md export
make[3]: Entering directory '/tmp/nix-build-nspr-4.19-armv7l-unknown-linux-gnueabihf.drv-8/nspr-4.19/nspr/pr/include/md'
../../../config/./nsinstall -R -m 444 ./_unixware.cfg ./_hpux32.cfg ./_symbian.cfg ./_irix32.cfg ./_irix64.cfg ./_winnt.cfg ./_scoos.cfg ./_netbsd.cfg ./_unixware7.cfg ./_solaris.cfg ./_aix64.cfg ./_win95.cfg ./_freebsd.cfg ./_beos.cfg ./_bsdi.cfg ./_darwin.cfg ./_qnx.cfg ./_linux.cfg ./_os2.cfg ./_hpux64.cfg ./_aix32.cfg ./_dgux.cfg ./_riscos.cfg ./_osf1.cfg ./_nto.cfg ./_openbsd.cfg ../../../dist/include/nspr/md
/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash: ../../../config/./nsinstall: cannot execute binary file: Exec format error
make[3]: *** [Makefile:22: export] Error 126
make[3]: Leaving directory '/tmp/nix-build-nspr-4.19-armv7l-unknown-linux-gnueabihf.drv-8/nspr-4.19/nspr/pr/include/md'
make[2]: *** [../../config/rules.mk:163: export] Error 2
make[2]: Leaving directory '/tmp/nix-build-nspr-4.19-armv7l-unknown-linux-gnueabihf.drv-8/nspr-4.19/nspr/pr/include'
make[1]: *** [../config/rules.mk:163: export] Error 2
make[1]: Leaving directory '/tmp/nix-build-nspr-4.19-armv7l-unknown-linux-gnueabihf.drv-8/nspr-4.19/nspr/pr'
make: *** [config/rules.mk:163: export] Error 2
builder for '/nix/store/5w5fin25vfmaqnigpma028d1bj5mvfzy-nspr-4.19-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 2
error: build of '/nix/store/5w5fin25vfmaqnigpma028d1bj5mvfzy-nspr-4.19-armv7l-unknown-linux-gnueabihf.drv' failed
```
### Steps to reproduce
```
$ cat nspr.nix
#!/bin/sh
nix-build -E 'let t1 = import <nixpkgs> {}; in let pkgs = import <nixpkgs> { crossSystem = { system = "armv7l-linux"; }; }; in pkgs.nspr'
$ bash ./nspr.nix
```
## Technical details

It seems like nsinstall is being built by the derivation and then used to finish building the derivation.  In a cross-compilation context, this fails because what was built cannot be run by the build platform.
```
exarkun@baryon:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-36-generic, Ubuntu, 18.04.1 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(exarkun): `"nixpkgs-18.09.1228.a4c4cbb613c"`
 - nixpkgs: `/home/exarkun/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50656
