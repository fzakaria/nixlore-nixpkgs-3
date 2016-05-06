From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bind fails to install on OS X (darwin)
Date: Fri, 06 May 2016 21:26:35 +0000
Message-ID: <15279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15279
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

bind fails to install on OS X. The error is below, and starts with `checking whether linking with OpenSSL works... no`.
### Steps to reproduce

```
$ nix-env -i bind
installing ‘bind-9.10.4’
these derivations will be built:
  /nix/store/54nni99j4ycwws6zfjwcvv8vxsdk895i-bind-9.10.4.drv
building path(s) ‘/nix/store/m452yx8smzgx35f6gpabknqp9c9dgkrh-bind-9.10.4’
unpacking sources
unpacking source archive /nix/store/64ln522mr5ilhvglj97my5zhc1sjvk75-bind-9.10.4.tar.gz
source root is bind-9.10.4
setting SOURCE_DATE_EPOCH to timestamp 1461775802 of file bind-9.10.4/srcid
patching sources
applying patch /nix/store/zrby82jw1g72gi9vmj954dg23glvl76x-remove-mkdir-var.patch
patching file Makefile.in
Hunk #1 succeeded at 56 (offset 3 lines).
configuring
fixing libtool script ./contrib/idn/idnkit-1.0-src/ltmain.sh
fixing libtool script ./ltmain.sh
fixing libtool script ./unit/atf-src/admin/ltmain.sh
configure flags: --disable-static --prefix=/nix/store/m452yx8smzgx35f6gpabknqp9c9dgkrh-bind-9.10.4 --localstatedir=/var --with-libtool --with-libxml2=/nix/store/xkfl46vqbdjc8hlvcw3ya9hixg6yrcc7-libxml2-2.9.3-dev --with-openssl=/nix/store/c6kijfc5py2805lmqczvmcws5cm9jg1l-openssl-1.0.2g-dev --without-atf --without-dlopen --without-docbook-xsl --without-gssapi --without-idn --without-idnlib --without-pkcs11 --without-purify --without-python 
checking build system type... x86_64-apple-darwin15.4.0
checking host system type... x86_64-apple-darwin15.4.0
checking whether make sets $(MAKE)... yes
checking how to print strings... printf
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking for a sed that does not truncate output... /nix/store/s9d6hl36m8y976qbk0vzggb4ryjvlvpn-gnused-4.2.2/bin/sed
checking for grep that handles long lines and -e... /nix/store/55cpx63ihk341nqswxnny9g4zdd5spwm-gnugrep-2.22/bin/grep
checking for egrep... /nix/store/55cpx63ihk341nqswxnny9g4zdd5spwm-gnugrep-2.22/bin/grep -E
checking for fgrep... /nix/store/55cpx63ihk341nqswxnny9g4zdd5spwm-gnugrep-2.22/bin/grep -F
checking for ld used by clang... /nix/store/pnv7v3jpc76kcfggx3dcv212l1j5ahfr-clang-wrapper-3.7.1/bin/ld
checking if the linker (/nix/store/pnv7v3jpc76kcfggx3dcv212l1j5ahfr-clang-wrapper-3.7.1/bin/ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... /nix/store/a1w86xp1zpycibf4sck68hxlw4x2vq1m-cctools-binutils-darwin/bin/nm
checking the name lister (/nix/store/a1w86xp1zpycibf4sck68hxlw4x2vq1m-cctools-binutils-darwin/bin/nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 196608
checking whether the shell understands some XSI constructs... yes
checking whether the shell understands "+="... yes
checking how to convert x86_64-apple-darwin15.4.0 file names to x86_64-apple-darwin15.4.0 format... func_convert_file_noop
checking how to convert x86_64-apple-darwin15.4.0 file names to toolchain format... func_convert_file_noop
checking for /nix/store/pnv7v3jpc76kcfggx3dcv212l1j5ahfr-clang-wrapper-3.7.1/bin/ld option to reload object files... -r
checking for objdump... no
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for ar... ar
checking for archiver @FILE support... no
checking for strip... strip
checking for ranlib... ranlib
checking for gawk... gawk
checking command to parse /nix/store/a1w86xp1zpycibf4sck68hxlw4x2vq1m-cctools-binutils-darwin/bin/nm output from clang object... ok
checking for sysroot... no
checking for mt... no
checking if : is a manifest tool... no
checking for dsymutil... dsymutil
checking for nmedit... no
checking for lipo... lipo
checking for otool... otool
checking for otool64... no
checking for -single_module linker flag... yes
checking for -exported_symbols_list linker flag... yes
checking for -force_load linker flag... yes
checking how to run the C preprocessor... clang -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if clang supports -fno-rtti -fno-exceptions... yes
checking for clang option to produce PIC... -fno-common -DPIC
checking if clang PIC flag -fno-common -DPIC works... yes
checking if clang static flag -static works... no
checking if clang supports -c -o file.o... yes
checking if clang supports -c -o file.o... (cached) yes
checking whether the clang linker (/nix/store/pnv7v3jpc76kcfggx3dcv212l1j5ahfr-clang-wrapper-3.7.1/bin/ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin15.4.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking for a BSD-compatible install... /nix/store/n7d0s1wcaffsd4x04apzx4hnllwswh5c-coreutils-8.25/bin/install -c
checking whether ln -s works... yes
checking for ar... /nix/store/a1w86xp1zpycibf4sck68hxlw4x2vq1m-cctools-binutils-darwin/bin/ar
checking for etags... no
checking for emacs-etags... no
checking for perl5... no
checking for perl... /nix/store/kks86bj9w2cpjzgniljqpjpiaf1xcy8m-perl-5.22.1/bin/perl
checking for python support... disabled
checking for gcc... (cached) clang
checking whether we are using the GNU C compiler... (cached) yes
checking whether clang accepts -g... (cached) yes
checking for clang option to accept ISO C89... (cached) none needed
checking for ANSI C header files... (cached) yes
checking for fcntl.h... yes
checking for regex.h... yes
checking for sys/time.h... yes
checking for unistd.h... (cached) yes
checking for sys/mman.h... yes
checking for sys/sockio.h... yes
checking for sys/select.h... yes
checking for sys/param.h... yes
checking for sys/sysctl.h... yes
checking for net/if6.h... no
checking for sys/socket.h... yes
checking for net/route.h... yes
checking for linux/netlink.h... no
checking for linux/rtnetlink.h... no
checking for an ANSI C-conforming const... yes
checking for inline... inline
checking for working volatile... yes
checking for sysctlbyname... yes
checking for flexible array members... yes
checking for mmap... yes
checking for seteuid... yes
checking for setresuid... no
checking for setegid... yes
checking for setresgid... no
checking for ftello... yes
checking for fseeko... yes
checking for static inline breakage... no
checking for size_t... yes
checking for ssize_t... yes
checking for uintptr_t... yes
checking for socklen_t... yes
checking whether time.h and sys/time.h may both be included... yes
checking for long long... yes
checking for uname... yes
checking for GCC noreturn attribute... yes
checking for struct lifconf... no
checking for kqueue... yes
checking epoll support... no
checking sys/devpoll.h usability... no
checking sys/devpoll.h presence... no
checking for sys/devpoll.h... no
checking devpoll.h usability... no
checking devpoll.h presence... no
checking for devpoll.h... no
checking if unistd.h or sys/types.h defines fd_set... yes
checking whether byte ordering is bigendian... no
checking for GeoIP support... disabled
checking for GSSAPI library... disabled
checking for random device... /dev/random
checking for /dev/random... yes
checking for arc4random... yes
checking for arc4random_addrandom... yes
checking whether to build with thread support... yes
checking for pthread_create in -lpthread... yes
checking for sigwait... yes
checking for pthread_attr_getstacksize... yes
checking for pthread_attr_setstacksize... yes
checking for PTHREAD_MUTEX_ADAPTIVE_NP... using standard lock type
checking sched.h usability... yes
checking sched.h presence... yes
checking for sched.h... yes
checking for sched_yield... yes
checking for pthread_yield... no
checking for pthread_yield_np... yes
checking for sysconf... yes
checking for libtool... yes
checking for Source Identity Token support... no
checking for OpenSSL library... using OpenSSL from /nix/store/c6kijfc5py2805lmqczvmcws5cm9jg1l-openssl-1.0.2g-dev/lib and /nix/store/c6kijfc5py2805lmqczvmcws5cm9jg1l-openssl-1.0.2g-dev/include
checking whether linking with OpenSSL works... no
configure: error: Could not run test program using OpenSSL from
/nix/store/c6kijfc5py2805lmqczvmcws5cm9jg1l-openssl-1.0.2g-dev/lib and /nix/store/c6kijfc5py2805lmqczvmcws5cm9jg1l-openssl-1.0.2g-dev/include.
Please check the argument to --with-openssl and your
shared library configuration (e.g., LD_LIBRARY_PATH).
builder for ‘/nix/store/54nni99j4ycwws6zfjwcvv8vxsdk895i-bind-9.10.4.drv’ failed with exit code 1
error: build of ‘/nix/store/54nni99j4ycwws6zfjwcvv8vxsdk895i-bind-9.10.4.drv’ failed
```
## Technical details
- System: Mac OS X 10.11.4
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre82521.fe0bb1e"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15279
