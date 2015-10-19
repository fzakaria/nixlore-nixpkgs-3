From: "jml" <jml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmate fails to build on Darwin
Date: Mon, 19 Oct 2015 17:35:51 +0000
Message-ID: <10481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10481
X-GitHub-Login: jml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to install tmate on OS X 10.10 with a master checkout of nixpkgs (947fdd6b7e7f9281bad024331f242e26bdc68916)

It fails with this error:

```
Makefile:1314: recipe for target 'msgpack/src/.libs/libmsgpackc.a' failed
make: *** [msgpack/src/.libs/libmsgpackc.a] Error 1
builder for ‘/nix/store/krv41sp7yhdb2wicqdsil33dh2h8bhq4-tmate-1.8.10.drv’ failed with exit code 2
error: build of ‘/nix/store/krv41sp7yhdb2wicqdsil33dh2h8bhq4-tmate-1.8.10.drv’ failed
```

Full output:

```
$ nix-env -iA nixpkgs.tmate
installing ‘tmate-1.8.10’
these derivations will be built:
  /nix/store/krv41sp7yhdb2wicqdsil33dh2h8bhq4-tmate-1.8.10.drv
building path(s) ‘/nix/store/vxsrqi1a4a1sz4qfxw97gkw2lwwik3mf-tmate-1.8.10’
unpacking sources
unpacking source archive /nix/store/ik95qxk5wwrazsamk2ihmshk56l8lfj2-tmate-1.8.10-src
source root is tmate-1.8.10-src
patching sources
configuring
main::scan_file() called too early to check prototype at /nix/store/ibaxgfdlvc6ml06nfxx5yybfw5hfg6d8-automake-1.10.3/bin/.aclocal-wrapped line 616.
configure.ac:18: installing `etc/compile'
configure.ac:9: installing `etc/config.guess'
configure.ac:9: installing `etc/config.sub'
configure.ac:7: installing `etc/install-sh'
configure.ac:7: installing `etc/missing'
Makefile.am: installing `etc/depcomp'
main::scan_file() called too early to check prototype at /nix/store/ibaxgfdlvc6ml06nfxx5yybfw5hfg6d8-automake-1.10.3/bin/.aclocal-wrapped line 616.
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/vxsrqi1a4a1sz4qfxw97gkw2lwwik3mf-tmate-1.8.10
checking for a BSD-compatible install... /nix/store/xdxv48i6p4rwv3v74r8bwjni9sck110g-coreutils-8.24/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/xdxv48i6p4rwv3v74r8bwjni9sck110g-coreutils-8.24/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking build system type... x86_64-apple-darwin14.5.0
checking host system type... x86_64-apple-darwin14.5.0
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking for style of include used by make... GNU
checking dependency style of clang... none
checking whether clang and cc understand -c and -o together... yes
checking how to run the C preprocessor... clang -E
checking for grep that handles long lines and -e... /nix/store/0g84myq00rzqfffpgxwzcn4f470yzhyf-gnugrep-2.21/bin/grep
checking for egrep... /nix/store/0g84myq00rzqfffpgxwzcn4f470yzhyf-gnugrep-2.21/bin/grep -E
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
checking bitstring.h usability... yes
checking bitstring.h presence... yes
checking for bitstring.h... yes
checking curses.h usability... yes
checking curses.h presence... yes
checking for curses.h... yes
checking dirent.h usability... yes
checking dirent.h presence... yes
checking for dirent.h... yes
checking fcntl.h usability... yes
checking fcntl.h presence... yes
checking for fcntl.h... yes
checking for inttypes.h... (cached) yes
checking libutil.h usability... no
checking libutil.h presence... no
checking for libutil.h... no
checking ncurses.h usability... yes
checking ncurses.h presence... yes
checking for ncurses.h... yes
checking ndir.h usability... no
checking ndir.h presence... no
checking for ndir.h... no
checking paths.h usability... yes
checking paths.h presence... yes
checking for paths.h... yes
checking pty.h usability... no
checking pty.h presence... no
checking for pty.h... no
checking for stdint.h... (cached) yes
checking sys/dir.h usability... yes
checking sys/dir.h presence... yes
checking for sys/dir.h... yes
checking sys/ndir.h usability... no
checking sys/ndir.h presence... no
checking for sys/ndir.h... no
checking sys/tree.h usability... no
checking sys/tree.h presence... no
checking for sys/tree.h... no
checking term.h usability... yes
checking term.h presence... yes
checking for term.h... yes
checking util.h usability... yes
checking util.h presence... yes
checking for util.h... yes
checking for gcc that whines about -I... yes
checking for glibc... no
checking for library containing clock_gettime... no
checking for inflate in -lz... yes
checking for CRYPTO_new_ex_data in -lcrypto... yes
checking for SSL_library_init in -lssl... yes
checking for pkg-config... /nix/store/c9i7qd85ll5znmfa1ayx25xllpn08wy7-pkg-config-0.28/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking for LIBEVENT... yes
checking for library containing setupterm... -lncurses
checking for b64_ntop... no
checking for b64_ntop with -lresolv... yes
checking for library containing inet_ntoa... none required
checking for library containing socket... none required
checking for socket in -lxnet... no
checking for CMSG_DATA... yes
checking for library containing imsg_init... no
checking for library containing forkpty... none required
checking for closefrom... no
checking for daemon... yes
checking for setenv... yes
checking for strlcpy... yes
checking for strlcat... yes
checking for asprintf... yes
checking for fgetln... yes
checking for strcasestr... yes
checking for strsep... yes
checking for strtonum... no
checking for strnvis... no
checking for getopt... yes
checking whether optarg is declared... yes
checking whether optind is declared... yes
checking whether optreset is declared... yes
checking if system getopt should be avoided... no
checking for bzero... yes
checking for dirfd... yes
checking for setproctitle... no
checking for sysconf... yes
checking for BSD-style unsigned types... yes
checking whether TAILQ_PREV is declared... yes
checking whether TAILQ_REPLACE is declared... no
checking for __progname... yes
checking whether F_CLOSEM is declared... no
checking for /proc/$$... no
checking platform... darwin
configure: creating ./config.status
config.status: creating Makefile
config.status: executing depfiles commands
building
make flags: SHELL=/nix/store/av9ybf7c0dr2mscxs5ccp8506ckvnj3l-bash-4.3-p42/bin/bash
cd libssh/build; ([ -f Makefile ] || cmake .. -DWITH_SFTP=OFF -DWITH_SERVER=OFF -DWITH_PCAP=OFF -DWITH_STATIC_LIB=ON -DWITH_GSSAPI=OFF)
-- The C compiler identification is Clang 3.6.2
-- Check for working C compiler: /nix/store/7ck6l3zps83c2l784rr7man6fmmz8xzl-clang-wrapper-3.6.2/bin/clang
-- Check for working C compiler: /nix/store/7ck6l3zps83c2l784rr7man6fmmz8xzl-clang-wrapper-3.6.2/bin/clang -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Performing Test WITH_FPIC
-- Performing Test WITH_FPIC - Success
-- Performing Test WITH_STACK_PROTECTOR
-- Performing Test WITH_STACK_PROTECTOR - Success
-- Found ZLIB: /nix/store/h1r2brlil9gb9fbvfpv7vnq8ssn9hvin-zlib-1.2.8/include
-- Found PkgConfig: /nix/store/c9i7qd85ll5znmfa1ayx25xllpn08wy7-pkg-config-0.28/bin/pkg-config (found version "0.28")
-- checking for module 'openssl'
--   found openssl, version 1.0.1p
-- Found OpenSSL: /nix/store/gq4dgvhy36g08ji918c72cyy8z498527-openssl-1.0.1p/lib/libssl.dylib;/nix/store/gq4dgvhy36g08ji918c72cyy8z498527-openssl-1.0.1p/lib/libcrypto.dylib
-- Looking for include file pthread.h
-- Looking for include file pthread.h - found
-- Looking for pthread_create
-- Looking for pthread_create - found
-- Found Threads: TRUE
-- Could NOT find NaCl (missing:  NACL_LIBRARIES NACL_INCLUDE_DIRS)
-- Looking for argp.h
-- Looking for argp.h - not found
-- Looking for pty.h
-- Looking for pty.h - not found
-- Looking for utmp.h
-- Looking for utmp.h - not found
-- Looking for termios.h
-- Looking for termios.h - found
-- Looking for unistd.h
-- Looking for unistd.h - found
-- Looking for util.h
-- Looking for util.h - found
-- Looking for libutil.h
-- Looking for libutil.h - not found
-- Looking for openssl/aes.h
-- Looking for openssl/aes.h - found
-- Looking for openssl/blowfish.h
-- Looking for openssl/blowfish.h - found
-- Looking for openssl/des.h
-- Looking for openssl/des.h - found
-- Looking for openssl/ecdh.h
-- Looking for openssl/ecdh.h - found
-- Looking for openssl/ec.h
-- Looking for openssl/ec.h - found
-- Looking for openssl/ecdsa.h
-- Looking for openssl/ecdsa.h - found
-- Looking for isblank
-- Looking for isblank - found
-- Looking for strncpy
-- Looking for strncpy - found
-- Looking for vsnprintf
-- Looking for vsnprintf - found
-- Looking for snprintf
-- Looking for snprintf - found
-- Looking for poll
-- Looking for poll - found
-- Looking for select
-- Looking for select - found
-- Looking for getaddrinfo
-- Looking for getaddrinfo - found
-- Looking for ntohll
-- Looking for ntohll - not found
-- Looking for htonll
-- Looking for htonll - not found
-- Looking for getaddrinfo in socket
-- Looking for getaddrinfo in socket - not found
-- Looking for inet_pton in nsl
-- Looking for inet_pton in nsl - not found
-- Looking for nanosleep in rt
-- Looking for nanosleep in rt - not found
-- Looking for clock_gettime in rt
-- Looking for clock_gettime in rt - not found
-- Looking for forkpty in util
-- Looking for forkpty in util - not found
-- Looking for cfmakeraw
-- Looking for cfmakeraw - found
-- Looking for strtoull
-- Looking for strtoull - found
-- Looking for __strtoull
-- Looking for __strtoull - not found
-- Performing Test HAVE_GCC_THREAD_LOCAL_STORAGE
-- Performing Test HAVE_GCC_THREAD_LOCAL_STORAGE - Success
-- Performing Test HAVE_MSC_THREAD_LOCAL_STORAGE
-- Performing Test HAVE_MSC_THREAD_LOCAL_STORAGE - Success
-- Performing Test HAVE_GCC_VOLATILE_MEMORY_PROTECTION
-- Performing Test HAVE_GCC_VOLATILE_MEMORY_PROTECTION - Success
-- Check if the system is big endian
-- Searching 16 bit integer
-- Looking for sys/types.h
-- Looking for sys/types.h - found
-- Looking for stdint.h
-- Looking for stdint.h - found
-- Looking for stddef.h
-- Looking for stddef.h - found
-- Check size of unsigned short
-- Check size of unsigned short - done
-- Using unsigned short
-- Check if the system is big endian - little endian
-- Could NOT find Doxygen (missing:  DOXYGEN_EXECUTABLE)
CMake Warning (dev) at CMakeLists.txt:100 (set):
  Policy CMP0053 is not set: Simplify variable reference and escape sequence
  evaluation.  Run "cmake --help-policy CMP0053" for policy details.  Use the
  cmake_policy command to set the policy and suppress this warning.

  For input:

    '@CMAKE_SHARED_LIBRARY_PREFIX@ssh@CMAKE_SHARED_LIBRARY_SUFFIX@'

  the old evaluation rules produce:

    'libssh.dylib'

  but the new evaluation rules produce:

    '@CMAKE_SHARED_LIBRARY_PREFIX@ssh@CMAKE_SHARED_LIBRARY_SUFFIX@'

  Using the old result for compatibility since the policy is not set.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at CMakeLists.txt:101 (set):
  Policy CMP0053 is not set: Simplify variable reference and escape sequence
  evaluation.  Run "cmake --help-policy CMP0053" for policy details.  Use the
  cmake_policy command to set the policy and suppress this warning.

  For input:

    '@CMAKE_SHARED_LIBRARY_PREFIX@ssh@CMAKE_SHARED_LIBRARY_SUFFIX@'

  the old evaluation rules produce:

    'libssh.dylib'

  but the new evaluation rules produce:

    '@CMAKE_SHARED_LIBRARY_PREFIX@ssh@CMAKE_SHARED_LIBRARY_SUFFIX@'

  Using the old result for compatibility since the policy is not set.
This warning is for project developers.  Use -Wno-dev to suppress it.

-- The CXX compiler identification is Clang 3.6.2
-- Check for working CXX compiler: /nix/store/7ck6l3zps83c2l784rr7man6fmmz8xzl-clang-wrapper-3.6.2/bin/clang++
-- Check for working CXX compiler: /nix/store/7ck6l3zps83c2l784rr7man6fmmz8xzl-clang-wrapper-3.6.2/bin/clang++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Could NOT find Argp (missing:  ARGP_LIBRARIES ARGP_INCLUDE_DIRS)
-- ********************************************
-- ********** libssh build options : **********
-- zlib support: ON
-- libgcrypt support: OFF
-- libnacl support: OFF
-- SSH-1 support: OFF
-- SFTP support: OFF
-- Server support : OFF
-- GSSAPI support : OFF
-- Pcap debugging support : OFF
-- With static library: ON
-- Unit testing: OFF
-- Client code Unit testing: OFF
-- Public API documentation generation
-- Benchmarks: OFF
-- ********************************************
-- Configuring done
CMake Warning (dev):
  Policy CMP0042 is not set: MACOSX_RPATH is enabled by default.  Run "cmake
  --help-policy CMP0042" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

  MACOSX_RPATH is not specified for the following targets:

   ssh_shared
   ssh_threads_shared

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Generating done
-- Build files have been written to: /private/var/folders/w4/_b6cpwnj1jb3jphtzkfrzr8w0000gn/T/nix-build-tmate-1.8.10.drv-0/tmate-1.8.10-src/libssh/build
make -C libssh/build ssh_static
make[1]: Entering directory '/private/var/folders/w4/_b6cpwnj1jb3jphtzkfrzr8w0000gn/T/nix-build-tmate-1.8.10.drv-0/tmate-1.8.10-src/libssh/build'
make[2]: Entering directory '/private/var/folders/w4/_b6cpwnj1jb3jphtzkfrzr8w0000gn/T/nix-build-tmate-1.8.10.drv-0/tmate-1.8.10-src/libssh/build'
make[3]: Entering directory '/private/var/folders/w4/_b6cpwnj1jb3jphtzkfrzr8w0000gn/T/nix-build-tmate-1.8.10.drv-0/tmate-1.8.10-src/libssh/build'
make[4]: Entering directory '/private/var/folders/w4/_b6cpwnj1jb3jphtzkfrzr8w0000gn/T/nix-build-tmate-1.8.10.drv-0/tmate-1.8.10-src/libssh/build'
Scanning dependencies of target ssh_static
make[4]: Leaving directory '/private/var/folders/w4/_b6cpwnj1jb3jphtzkfrzr8w0000gn/T/nix-build-tmate-1.8.10.drv-0/tmate-1.8.10-src/libssh/build'
make[4]: Entering directory '/private/var/folders/w4/_b6cpwnj1jb3jphtzkfrzr8w0000gn/T/nix-build-tmate-1.8.10.drv-0/tmate-1.8.10-src/libssh/build'
[  2%] Building C object src/CMakeFiles/ssh_static.dir/agent.c.o
[  5%] Building C object src/CMakeFiles/ssh_static.dir/auth.c.o
[  8%] Building C object src/CMakeFiles/ssh_static.dir/base64.c.o
[  8%] Building C object src/CMakeFiles/ssh_static.dir/bignum.c.o
[ 11%] Building C object src/CMakeFiles/ssh_static.dir/buffer.c.o
[ 13%] Building C object src/CMakeFiles/ssh_static.dir/callbacks.c.o
[ 16%] Building C object src/CMakeFiles/ssh_static.dir/channels.c.o
[ 16%] Building C object src/CMakeFiles/ssh_static.dir/client.c.o
[ 19%] Building C object src/CMakeFiles/ssh_static.dir/config.c.o
[ 22%] Building C object src/CMakeFiles/ssh_static.dir/connect.c.o
[ 25%] Building C object src/CMakeFiles/ssh_static.dir/curve25519.c.o
[ 25%] Building C object src/CMakeFiles/ssh_static.dir/dh.c.o
[ 27%] Building C object src/CMakeFiles/ssh_static.dir/ecdh.c.o
[ 30%] Building C object src/CMakeFiles/ssh_static.dir/ed25519.c.o
[ 33%] Building C object src/CMakeFiles/ssh_static.dir/error.c.o
[ 36%] Building C object src/CMakeFiles/ssh_static.dir/fe25519.c.o
[ 36%] Building C object src/CMakeFiles/ssh_static.dir/ge25519.c.o
[ 38%] Building C object src/CMakeFiles/ssh_static.dir/getpass.c.o
[ 41%] Building C object src/CMakeFiles/ssh_static.dir/init.c.o
[ 44%] Building C object src/CMakeFiles/ssh_static.dir/kex.c.o
[ 44%] Building C object src/CMakeFiles/ssh_static.dir/known_hosts.c.o
[ 47%] Building C object src/CMakeFiles/ssh_static.dir/legacy.c.o
[ 50%] Building C object src/CMakeFiles/ssh_static.dir/libcrypto.c.o
[ 52%] Building C object src/CMakeFiles/ssh_static.dir/log.c.o
[ 52%] Building C object src/CMakeFiles/ssh_static.dir/match.c.o
[ 55%] Building C object src/CMakeFiles/ssh_static.dir/messages.c.o
[ 58%] Building C object src/CMakeFiles/ssh_static.dir/misc.c.o
[ 61%] Building C object src/CMakeFiles/ssh_static.dir/options.c.o
[ 63%] Building C object src/CMakeFiles/ssh_static.dir/packet.c.o
[ 63%] Building C object src/CMakeFiles/ssh_static.dir/packet_cb.c.o
[ 66%] Building C object src/CMakeFiles/ssh_static.dir/packet_crypt.c.o
[ 69%] Building C object src/CMakeFiles/ssh_static.dir/pcap.c.o
[ 72%] Building C object src/CMakeFiles/ssh_static.dir/pki.c.o
[ 72%] Building C object src/CMakeFiles/ssh_static.dir/pki_ed25519.c.o
[ 75%] Building C object src/CMakeFiles/ssh_static.dir/poll.c.o
[ 77%] Building C object src/CMakeFiles/ssh_static.dir/session.c.o
[ 80%] Building C object src/CMakeFiles/ssh_static.dir/sc25519.c.o
[ 80%] Building C object src/CMakeFiles/ssh_static.dir/scp.c.o
[ 83%] Building C object src/CMakeFiles/ssh_static.dir/socket.c.o
[ 86%] Building C object src/CMakeFiles/ssh_static.dir/string.c.o
[ 88%] Building C object src/CMakeFiles/ssh_static.dir/threads.c.o
[ 91%] Building C object src/CMakeFiles/ssh_static.dir/wrapper.c.o
[ 91%] Building C object src/CMakeFiles/ssh_static.dir/pki_crypto.c.o
[ 94%] Building C object src/CMakeFiles/ssh_static.dir/gzip.c.o
[ 97%] Building C object src/CMakeFiles/ssh_static.dir/curve25519_ref.c.o
[100%] Linking C static library libssh.a
make[4]: Leaving directory '/private/var/folders/w4/_b6cpwnj1jb3jphtzkfrzr8w0000gn/T/nix-build-tmate-1.8.10.drv-0/tmate-1.8.10-src/libssh/build'
[100%] Built target ssh_static
make[3]: Leaving directory '/private/var/folders/w4/_b6cpwnj1jb3jphtzkfrzr8w0000gn/T/nix-build-tmate-1.8.10.drv-0/tmate-1.8.10-src/libssh/build'
make[2]: Leaving directory '/private/var/folders/w4/_b6cpwnj1jb3jphtzkfrzr8w0000gn/T/nix-build-tmate-1.8.10.drv-0/tmate-1.8.10-src/libssh/build'
make[1]: Leaving directory '/private/var/folders/w4/_b6cpwnj1jb3jphtzkfrzr8w0000gn/T/nix-build-tmate-1.8.10.drv-0/tmate-1.8.10-src/libssh/build'
cd msgpack; ([ -f Makefile ] || (./bootstrap && ./configure))
./bootstrap: line 120: glibtoolize: command not found
main::scan_file() called too early to check prototype at /nix/store/ibaxgfdlvc6ml06nfxx5yybfw5hfg6d8-automake-1.10.3/bin/.aclocal-wrapped line 616.
configure.in:23: installing `ac/compile'
configure.in:28: installing `ac/config.guess'
configure.in:28: installing `ac/config.sub'
configure.in:3: installing `ac/install-sh'
configure.in:28: required file `ac/ltmain.sh' not found
configure.in:3: installing `ac/missing'
src/Makefile.am: installing `ac/depcomp'
Makefile.am: installing `./INSTALL'
checking for a BSD-compatible install... /nix/store/xdxv48i6p4rwv3v74r8bwjni9sck110g-coreutils-8.24/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/xdxv48i6p4rwv3v74r8bwjni9sck110g-coreutils-8.24/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking for style of include used by make... GNU
checking dependency style of clang... gcc3
checking if C++ API is enabled...
checking whether we are using the GNU C++ compiler... yes
checking whether clang++ accepts -g... yes
checking dependency style of clang++... gcc3
checking whether clang and cc understand -c and -o together... yes
checking build system type... x86_64-apple-darwin14.5.0
checking host system type... x86_64-apple-darwin14.5.0
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/d6iwvpqdxmsz3xy1mrkmfnbp99sn5r35-gnused-4.2.2/bin/sed
checking for grep that handles long lines and -e... /nix/store/0g84myq00rzqfffpgxwzcn4f470yzhyf-gnugrep-2.21/bin/grep
checking for egrep... /nix/store/0g84myq00rzqfffpgxwzcn4f470yzhyf-gnugrep-2.21/bin/grep -E
checking for fgrep... /nix/store/0g84myq00rzqfffpgxwzcn4f470yzhyf-gnugrep-2.21/bin/grep -F
checking for ld used by clang... /nix/store/7ck6l3zps83c2l784rr7man6fmmz8xzl-clang-wrapper-3.6.2/bin/ld
checking if the linker (/nix/store/7ck6l3zps83c2l784rr7man6fmmz8xzl-clang-wrapper-3.6.2/bin/ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... /nix/store/hi6vb7q5s9q06k49b2jvv07d0wangj6v-cctools-binutils-darwin/bin/nm
checking the name lister (/nix/store/hi6vb7q5s9q06k49b2jvv07d0wangj6v-cctools-binutils-darwin/bin/nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 196608
checking how to convert x86_64-apple-darwin14.5.0 file names to x86_64-apple-darwin14.5.0 format... func_convert_file_noop
checking how to convert x86_64-apple-darwin14.5.0 file names to toolchain format... func_convert_file_noop
checking for /nix/store/7ck6l3zps83c2l784rr7man6fmmz8xzl-clang-wrapper-3.6.2/bin/ld option to reload object files... -r
checking for objdump... no
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for ar... ar
checking for archiver @FILE support... no
checking for strip... strip
checking for ranlib... ranlib
checking command to parse /nix/store/hi6vb7q5s9q06k49b2jvv07d0wangj6v-cctools-binutils-darwin/bin/nm output from clang object... ok
checking for sysroot... no
checking for a working dd... /nix/store/xdxv48i6p4rwv3v74r8bwjni9sck110g-coreutils-8.24/bin/dd
checking how to truncate binary pipes... /nix/store/xdxv48i6p4rwv3v74r8bwjni9sck110g-coreutils-8.24/bin/dd bs=4096 count=1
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
checking whether the clang linker (/nix/store/7ck6l3zps83c2l784rr7man6fmmz8xzl-clang-wrapper-3.6.2/bin/ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin14.5.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... yes
checking how to run the C++ preprocessor... clang++ -E
checking for ld used by clang++... /nix/store/7ck6l3zps83c2l784rr7man6fmmz8xzl-clang-wrapper-3.6.2/bin/ld
checking if the linker (/nix/store/7ck6l3zps83c2l784rr7man6fmmz8xzl-clang-wrapper-3.6.2/bin/ld) is GNU ld... no
checking whether the clang++ linker (/nix/store/7ck6l3zps83c2l784rr7man6fmmz8xzl-clang-wrapper-3.6.2/bin/ld) supports shared libraries... yes
checking for clang++ option to produce PIC... -fno-common -DPIC
checking if clang++ PIC flag -fno-common -DPIC works... yes
checking if clang++ static flag -static works... no
checking if clang++ supports -c -o file.o... yes
checking if clang++ supports -c -o file.o... (cached) yes
checking whether the clang++ linker (/nix/store/7ck6l3zps83c2l784rr7man6fmmz8xzl-clang-wrapper-3.6.2/bin/ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin14.5.0 dyld
checking how to hardcode library paths into programs... immediate
checking dependency style of clang... gcc3
checking if debug option is enabled...
checking for __sync_* atomic operations... yes
configure: creating ./config.status
config.status: error: cannot find input file: `Makefile.in'
Makefile:1314: recipe for target 'msgpack/src/.libs/libmsgpackc.a' failed
make: *** [msgpack/src/.libs/libmsgpackc.a] Error 1
builder for ‘/nix/store/krv41sp7yhdb2wicqdsil33dh2h8bhq4-tmate-1.8.10.drv’ failed with exit code 2
error: build of ‘/nix/store/krv41sp7yhdb2wicqdsil33dh2h8bhq4-tmate-1.8.10.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10481
