From: "mk0x9" <mk0x9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build mpd on darwin
Date: Sat, 18 Jul 2015 13:38:10 +0000
Message-ID: <8880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8880
X-GitHub-Login: mk0x9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix fails to build libjack2 and libpulseaudio on darwin too (probably another two issues should be filed?). mpd build log is the third one.

```
# building libjack2
$ nix-env -iA nixpkgs.mpd
installing ‘mpd-0.19.9’
these derivations will be built:
  /nix/store/dbxs3ccvk5yh6d733fwc27qa2qc0vvp7-libpulseaudio-6.0.drv
  /nix/store/rsqj3bi29i02f76r2n6gjczfr8bh9h49-libjack2-2015-06-02.drv
  /nix/store/ri7301vzcfmj9scqkxc9kp103gcn61cj-mpd-0.19.9.drv
building path(s) ‘/nix/store/d6si75dd3cr08crkp40z5aiwbcnx53f4-libjack2-2015-06-02’
unpacking sources
unpacking source archive /nix/store/l7xm0xdzyblh16fp5xdd9f3ck1cvdcvx-jack2-b5bceb50c708f55cc569c3e1f0f1876a49fbdade-src
source root is jack2-b5bceb50c708f55cc569c3e1f0f1876a49fbdade-src
patching sources
configuring
Setting top to                           : /private/var/folders/88/87xff5j51sq8j41rw21lw6200000gn/T/nix-build-libjack2-2015-06-02.drv-0/jack2-b5bceb50c708f55cc569c3e1f0f1876a49fbdade-src 
Setting out to                           : /private/var/folders/88/87xff5j51sq8j41rw21lw6200000gn/T/nix-build-libjack2-2015-06-02.drv-0/jack2-b5bceb50c708f55cc569c3e1f0f1876a49fbdade-src/build 
Checking for 'clang++' (C++ compiler)    : clang++ 
Checking for 'clang' (C compiler)        : clang 
MacOS X detected 
Checking for program 'doxygen'           : not found 
Checking for program 'pkg-config'        : /nix/store/im3awpikais2v7wls5vndrh3lpg0phzj-pkg-config-0.28/bin/pkg-config 
Checking for 'alsa' >= 1.0.18            : not found 
Checking for 'libffado' >= 1.999.17      : not found 
Checking for 'libfreebob' >= 1.0.0       : not found 
Checking for 'gtkIOStream' >= 1.4.0      : not found 
Checking for 'eigen3' >= 3.1.2           : not found 
Checking for header windows.h            : not found 
Checking for 'portaudio-2.0' >= 19       : not found 
Checking for header mmsystem.h           : no 
Checking for 'celt' >= 0.11.0            : not found 
Checking for 'celt' >= 0.8.0             : not found 
Checking for 'celt' >= 0.7.0             : not found 
Checking for 'celt' >= 0.5.0             : not found 
Checking for header opus/opus_custom.h   : yes 
Checking for 'opus' >= 0.9.0             : yes 
Checking for 'samplerate' >= 0           : yes 
Checking for 'sndfile' >= 0              : yes 
Checking for library readline            : yes 
Checking for header readline/readline.h  : yes 
Checking for 'dbus-1' >= 1.0.0           : yes 
Checking for 'dbus-1'                    : yes 
Checking for 'expat'                     : yes 

==================                      
JACK 1.9.11 svn revision will checked and eventually updated during build
Build with a maximum of 64 JACK clients
Build with a maximum of 768 ports per application
Install prefix                           :  /nix/store/d6si75dd3cr08crkp40z5aiwbcnx53f4-libjack2-2015-06-02 
Library directory                        :  /nix/store/d6si75dd3cr08crkp40z5aiwbcnx53f4-libjack2-2015-06-02/lib 
Drivers directory                        :  /nix/store/d6si75dd3cr08crkp40z5aiwbcnx53f4-libjack2-2015-06-02/lib/jack 
Build debuggable binaries                :  no 
C compiler flags                         :  ['-Wall'] 
C++ compiler flags                       :  ['-Wall'] 
Linker flags                             :  [] 
Build with engine profiling              :  yes 
Build with 32/64 bits mixed mode         :  no 
Build standard JACK (jackd)              :  yes 
Build D-Bus JACK (jackdbus)              :  yes 
Autostart method                         :  dbus 
WARNING !! mixing both jackd and jackdbus may cause issues:
WARNING !! jackdbus does not use .jackdrc nor qjackctl settings
Build doxygen documentation              :  no 
Enable ALSA driver                       :  no 
Enable FireWire driver (FFADO)           :  no 
Enable FreeBob driver                    :  no 
Enable IIO driver                        :  no 
Enable Portaudio driver                  :  no 
Enable WinMME driver                     :  no 
Build with CELT                          :  no 
Build Opus netjack2                      :  yes 
Build with libsamplerate                 :  yes 
Build with libsndfile                    :  yes 
Build with readline                      :  yes 
D-Bus service install directory          :  /nix/store/d6si75dd3cr08crkp40z5aiwbcnx53f4-libjack2-2015-06-02/share/dbus-1/services 

WARNING: D-Bus session services directory as reported by pkg-config is
WARNING: /nix/store/b954n3vbihbq4cy4i33mlrc1lw33mlbl-dbus-libs-1.8.16/share/dbus-1/services
WARNING: but service file will be installed in
WARNING: /nix/store/d6si75dd3cr08crkp40z5aiwbcnx53f4-libjack2-2015-06-02/share/dbus-1/services
WARNING: You may need to adjust your D-Bus configuration after installing jackdbus
WARNING: You can override dbus service install directory
WARNING: with --enable-pkg-config-dbus-service-dir option to this script

'configure' finished successfully (0.605s)
building
Waf: Entering directory `/private/var/folders/88/87xff5j51sq8j41rw21lw6200000gn/T/nix-build-libjack2-2015-06-02.drv-0/jack2-b5bceb50c708f55cc569c3e1f0f1876a49fbdade-src/build'
make[1]: Entering directory `/private/var/folders/88/87xff5j51sq8j41rw21lw6200000gn/T/nix-build-libjack2-2015-06-02.drv-0/jack2-b5bceb50c708f55cc569c3e1f0f1876a49fbdade-src/build'
Traceback (most recent call last):
  File "/private/var/folders/88/87xff5j51sq8j41rw21lw6200000gn/T/nix-build-libjack2-2015-06-02.drv-0/jack2-b5bceb50c708f55cc569c3e1f0f1876a49fbdade-src/waflib/Scripting.py", line 150, in waf_entry_point
    run_commands()
  File "/private/var/folders/88/87xff5j51sq8j41rw21lw6200000gn/T/nix-build-libjack2-2015-06-02.drv-0/jack2-b5bceb50c708f55cc569c3e1f0f1876a49fbdade-src/waflib/Scripting.py", line 252, in run_commands
    ctx = run_command(cmd_name)
  File "/private/var/folders/88/87xff5j51sq8j41rw21lw6200000gn/T/nix-build-libjack2-2015-06-02.drv-0/jack2-b5bceb50c708f55cc569c3e1f0f1876a49fbdade-src/waflib/Scripting.py", line 236, in run_command
    ctx.execute()
  File "/private/var/folders/88/87xff5j51sq8j41rw21lw6200000gn/T/nix-build-libjack2-2015-06-02.drv-0/jack2-b5bceb50c708f55cc569c3e1f0f1876a49fbdade-src/waflib/Scripting.py", line 577, in execute
    return execute_method(self)
  File "/private/var/folders/88/87xff5j51sq8j41rw21lw6200000gn/T/nix-build-libjack2-2015-06-02.drv-0/jack2-b5bceb50c708f55cc569c3e1f0f1876a49fbdade-src/waflib/Build.py", line 246, in execute
    self.execute_build()
  File "/private/var/folders/88/87xff5j51sq8j41rw21lw6200000gn/T/nix-build-libjack2-2015-06-02.drv-0/jack2-b5bceb50c708f55cc569c3e1f0f1876a49fbdade-src/waflib/Build.py", line 259, in execute_build
    self.recurse([self.run_dir])
  File "/private/var/folders/88/87xff5j51sq8j41rw21lw6200000gn/T/nix-build-libjack2-2015-06-02.drv-0/jack2-b5bceb50c708f55cc569c3e1f0f1876a49fbdade-src/waflib/Context.py", line 303, in recurse
    user_function(self)
  File "/private/var/folders/88/87xff5j51sq8j41rw21lw6200000gn/T/nix-build-libjack2-2015-06-02.drv-0/jack2-b5bceb50c708f55cc569c3e1f0f1876a49fbdade-src/wscript", line 713, in build
    bld.recurse('macosx')
  File "/private/var/folders/88/87xff5j51sq8j41rw21lw6200000gn/T/nix-build-libjack2-2015-06-02.drv-0/jack2-b5bceb50c708f55cc569c3e1f0f1876a49fbdade-src/waflib/Context.py", line 303, in recurse
    user_function(self)
  File "/private/var/folders/88/87xff5j51sq8j41rw21lw6200000gn/T/nix-build-libjack2-2015-06-02.drv-0/jack2-b5bceb50c708f55cc569c3e1f0f1876a49fbdade-src/macosx/wscript", line 50, in build
    jackd = bld.new_task_gen('cxx', 'program')
AttributeError: 'BuildContext' object has no attribute 'new_task_gen'
builder for ‘/nix/store/rsqj3bi29i02f76r2n6gjczfr8bh9h49-libjack2-2015-06-02.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/ri7301vzcfmj9scqkxc9kp103gcn61cj-mpd-0.19.9.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ri7301vzcfmj9scqkxc9kp103gcn61cj-mpd-0.19.9.drv’ failed
```

After disabling libjack2:

```
# building libpulseaudio
$ nix-env -iA nixpkgs.mpd
installing ‘mpd-0.19.9’
these derivations will be built:
  /nix/store/dbxs3ccvk5yh6d733fwc27qa2qc0vvp7-libpulseaudio-6.0.drv
  /nix/store/ag29h7xi5l4h13vgkzyx4x7b0w9c8p92-mpd-0.19.9.drv
building path(s) ‘/nix/store/3nhc6lxrx05iyw6w2g91jx0g63wsivvy-libpulseaudio-6.0’
unpacking sources
unpacking source archive /nix/store/q54zrl6zm3kcxklpsrgfsbcn1n4rmnfg-pulseaudio-6.0.tar.xz
source root is pulseaudio-6.0
patching sources
applying patch /nix/store/vzn7rzqr2f4wkcjyssyb1lx0cqp6z1s5-caps-fix.patch
patching file configure.ac
autoreconfPhase
autoreconf: Entering directory `.'
autoreconf: running: autopoint --force
Copying file m4/codeset.m4
Copying file m4/fcntl-o.m4
Copying file m4/glibc2.m4
Copying file m4/glibc21.m4
Copying file m4/intdiv0.m4
Copying file m4/intl.m4
Copying file m4/intldir.m4
Copying file m4/intmax.m4
Copying file m4/inttypes-pri.m4
Copying file m4/inttypes_h.m4
Copying file m4/lcmessage.m4
Copying file m4/lock.m4
Copying file m4/longlong.m4
Copying file m4/printf-posix.m4
Copying file m4/size_max.m4
Copying file m4/stdint_h.m4
Copying file m4/threadlib.m4
Copying file m4/uintmax_t.m4
Copying file m4/visibility.m4
Copying file m4/wchar_t.m4
Copying file m4/wint_t.m4
Copying file m4/xsize.m4
Copying file po/Makefile.in.in
Copying file po/Makevars.template
Copying file po/Rules-quot
Copying file po/boldquot.sed
Copying file po/en@boldquot.header
Copying file po/en@quot.header
Copying file po/insert-header.sin
Copying file po/quot.sed
Copying file po/remove-potcdate.sin
autoreconf: running: aclocal --force -I m4
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'build-aux'.
libtoolize: copying file 'build-aux/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
autoreconf: running: /nix/store/xciig5mmb6kgrk888z7h2zljn7j9g015-autoconf-2.69/bin/autoconf --force
autoreconf: running: /nix/store/xciig5mmb6kgrk888z7h2zljn7j9g015-autoconf-2.69/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:106: warning: The 'AM_PROG_MKDIR_P' macro is deprecated, and its use is discouraged.
configure.ac:106: You should use the Autoconf-provided 'AC_PROG_MKDIR_P' macro instead,
configure.ac:106: and use '$(MKDIR_P)' instead of '$(mkdir_p)'in your Makefile.am files.
configure.ac:82: installing 'build-aux/compile'
configure.ac:29: installing 'build-aux/missing'
src/Makefile.am: installing 'build-aux/depcomp'
autoreconf: Leaving directory `.'
configuring
patching script interpreter paths in bootstrap.sh
bootstrap.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/sl3scf6za8b9bpr4ynfkfh6sqn3rcdvl-bash-4.3-p33/bin/bash "
Marking tarball version as modified.
autoreconf: Entering directory `.'
autoreconf: running: intltoolize --automake --copy --force
autoreconf: running: aclocal --force -I m4
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'build-aux'.
libtoolize: copying file 'build-aux/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
autoreconf: running: /nix/store/xciig5mmb6kgrk888z7h2zljn7j9g015-autoconf-2.69/bin/autoconf --force
autoreconf: running: /nix/store/xciig5mmb6kgrk888z7h2zljn7j9g015-autoconf-2.69/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:106: warning: The 'AM_PROG_MKDIR_P' macro is deprecated, and its use is discouraged.
configure.ac:106: You should use the Autoconf-provided 'AC_PROG_MKDIR_P' macro instead,
configure.ac:106: and use '$(MKDIR_P)' instead of '$(mkdir_p)'in your Makefile.am files.
configure.ac:82: installing 'build-aux/compile'
configure.ac:29: installing 'build-aux/missing'
src/Makefile.am: installing 'build-aux/depcomp'
autoreconf: Leaving directory `.'
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/3nhc6lxrx05iyw6w2g91jx0g63wsivvy-libpulseaudio-6.0 --disable-solaris --disable-jack --disable-oss-output --localstatedir=/var --sysconfdir=/etc --with-access-group=audio --with-mac-sysroot=/ 
checking for a BSD-compatible install... /nix/store/ymf7864yh4xpf2f4c2qw94aa11x95pbf-coreutils-8.23/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/ymf7864yh4xpf2f4c2qw94aa11x95pbf-coreutils-8.23/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether UID '501' is supported by ustar format... yes
checking whether GID '20' is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking build system type... x86_64-apple-darwin14.4.0
checking host system type... x86_64-apple-darwin14.4.0
checking for stow... no
checking whether make supports nested variables... (cached) yes
checking whether ln -s works... yes
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking whether clang understands -c and -o together... yes
checking for style of include used by make... GNU
checking dependency style of clang... none
checking for clang option to accept ISO C99... none needed
checking whether we are using the GNU C++ compiler... yes
checking whether clang++ accepts -g... yes
checking dependency style of clang++... none
checking how to run the C preprocessor... clang -E
checking for grep that handles long lines and -e... /nix/store/g7xqfanl0pcrgyrk6jjvfn1r084pdlm3-gnugrep-2.21/bin/grep
checking for egrep... /nix/store/g7xqfanl0pcrgyrk6jjvfn1r084pdlm3-gnugrep-2.21/bin/grep -E
checking whether clang needs -traditional... no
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
checking minix/config.h usability... no
checking minix/config.h presence... no
checking for minix/config.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking for gm4... no
checking for m4... m4
checking for pkg-config... /nix/store/im3awpikais2v7wls5vndrh3lpg0phzj-pkg-config-0.28/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking whether NLS is requested... yes
checking for intltool >= 0.35.0... 0.51.0 found
checking for intltool-update... /nix/store/2ps32vpparnap8v6g39fmpd9g8nqyi4a-intltool-0.51.0/bin/intltool-update
checking for intltool-merge... /nix/store/2ps32vpparnap8v6g39fmpd9g8nqyi4a-intltool-0.51.0/bin/intltool-merge
checking for intltool-extract... /nix/store/2ps32vpparnap8v6g39fmpd9g8nqyi4a-intltool-0.51.0/bin/intltool-extract
checking for xgettext... /nix/store/cxc6jv8xs01djy7dpkgncwfaapka8vfa-gettext-0.19.4/bin/xgettext
checking for msgmerge... /nix/store/cxc6jv8xs01djy7dpkgncwfaapka8vfa-gettext-0.19.4/bin/msgmerge
checking for msgfmt... /nix/store/cxc6jv8xs01djy7dpkgncwfaapka8vfa-gettext-0.19.4/bin/msgfmt
checking for gmsgfmt... /nix/store/cxc6jv8xs01djy7dpkgncwfaapka8vfa-gettext-0.19.4/bin/msgfmt
checking for perl... /nix/store/lsaj4zidk0k7imc1ipxrfi69994245vb-perl-5.20.2/bin/perl
checking for perl >= 5.8.1... 5.20.2
checking for XML::Parser... ok
checking for msgfmt... (cached) /nix/store/cxc6jv8xs01djy7dpkgncwfaapka8vfa-gettext-0.19.4/bin/msgfmt
checking for gmsgfmt... (cached) /nix/store/cxc6jv8xs01djy7dpkgncwfaapka8vfa-gettext-0.19.4/bin/msgfmt
checking for xgettext... (cached) /nix/store/cxc6jv8xs01djy7dpkgncwfaapka8vfa-gettext-0.19.4/bin/xgettext
checking for msgmerge... (cached) /nix/store/cxc6jv8xs01djy7dpkgncwfaapka8vfa-gettext-0.19.4/bin/msgmerge
checking for ld used by GCC... /nix/store/7b29a419d9z9zxrh7n7ran0a1jxpz7ky-clang-wrapper-3.6.1/bin/ld
checking if the linker (/nix/store/7b29a419d9z9zxrh7n7ran0a1jxpz7ky-clang-wrapper-3.6.1/bin/ld) is GNU ld... no
checking for shared library run path origin... done
checking for CFPreferencesCopyAppValue... yes
checking for CFLocaleCopyCurrent... yes
checking for GNU gettext in libc... no
checking for iconv... yes
checking for working iconv... yes
checking how to link with libiconv... -liconv
checking for GNU gettext in libintl... yes
checking whether to use NLS... yes
checking where the gettext function comes from... external libintl
checking how to link with libintl... -lintl -Wl,-framework -Wl,CoreFoundation
checking host operating system... darwin
checking whether C compiler accepts -Wall... yes
checking whether C compiler accepts -W... yes
checking whether C compiler accepts -Wextra... yes
checking whether C compiler accepts -pipe... yes
checking whether C compiler accepts -Wno-long-long... yes
checking whether C compiler accepts -Wno-overlength-strings... yes
checking whether C compiler accepts -Wunsafe-loop-optimizations... no
checking whether C compiler accepts -Wundef... yes
checking whether C compiler accepts -Wformat=2... yes
checking whether C compiler accepts -Wlogical-op... no
checking whether C compiler accepts -Wsign-compare... yes
checking whether C compiler accepts -Wformat-security... yes
checking whether C compiler accepts -Wmissing-include-dirs... yes
checking whether C compiler accepts -Wformat-nonliteral... yes
checking whether C compiler accepts -Wold-style-definition... yes
checking whether C compiler accepts -Wpointer-arith... yes
checking whether C compiler accepts -Winit-self... yes
checking whether C compiler accepts -Wdeclaration-after-statement... yes
checking whether C compiler accepts -Wfloat-equal... yes
checking whether C compiler accepts -Wmissing-prototypes... yes
checking whether C compiler accepts -Wstrict-prototypes... yes
checking whether C compiler accepts -Wredundant-decls... yes
checking whether C compiler accepts -Wmissing-declarations... yes
checking whether C compiler accepts -Wmissing-noreturn... yes
checking whether C compiler accepts -Wshadow... yes
checking whether C compiler accepts -Wendif-labels... yes
checking whether C compiler accepts -Wcast-align... yes
checking whether C compiler accepts -Wstrict-aliasing... yes
checking whether C compiler accepts -Wwrite-strings... yes
checking whether C compiler accepts -Wno-unused-parameter... yes
checking whether C compiler accepts -ffast-math... yes
checking whether C compiler accepts -fno-common... yes
checking whether C compiler accepts -fdiagnostics-show-option... yes
checking whether C compiler accepts -fdiagnostics-color=auto... yes
checking whether the linker accepts "-Wl,-version-script=./src/map-file"... no
checking whether the linker accepts -Wl,-z,now... no
checking whether the linker accepts -Wl,-z,nodelete... no
checking whether the linker accepts -Wl,--no-undefined... no
checking whether the linker accepts -Wl,-z,defs... no
checking whether clang knows __sync_bool_compare_and_swap()... yes
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/cvnm9sk6y232zqixwxv122m4b4bvh84h-gnused-4.2.2/bin/sed
checking for fgrep... /nix/store/g7xqfanl0pcrgyrk6jjvfn1r084pdlm3-gnugrep-2.21/bin/grep -F
checking for ld used by clang... /nix/store/7b29a419d9z9zxrh7n7ran0a1jxpz7ky-clang-wrapper-3.6.1/bin/ld
checking if the linker (/nix/store/7b29a419d9z9zxrh7n7ran0a1jxpz7ky-clang-wrapper-3.6.1/bin/ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... /nix/store/i60vamprsy7pbv7msyr8nfqdv05w3v6i-cctools-port-862/bin/nm
checking the name lister (/nix/store/i60vamprsy7pbv7msyr8nfqdv05w3v6i-cctools-port-862/bin/nm) interface... BSD nm
checking the maximum length of command line arguments... 196608
checking how to convert x86_64-apple-darwin14.4.0 file names to x86_64-apple-darwin14.4.0 format... func_convert_file_noop
checking how to convert x86_64-apple-darwin14.4.0 file names to toolchain format... func_convert_file_noop
checking for /nix/store/7b29a419d9z9zxrh7n7ran0a1jxpz7ky-clang-wrapper-3.6.1/bin/ld option to reload object files... -r
checking for objdump... no
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for ar... ar
checking for archiver @FILE support... no
checking for strip... strip
checking for ranlib... ranlib
checking command to parse /nix/store/i60vamprsy7pbv7msyr8nfqdv05w3v6i-cctools-port-862/bin/nm output from clang object... ok
checking for sysroot... no
checking for a working dd... /nix/store/ymf7864yh4xpf2f4c2qw94aa11x95pbf-coreutils-8.23/bin/dd
checking how to truncate binary pipes... /nix/store/ymf7864yh4xpf2f4c2qw94aa11x95pbf-coreutils-8.23/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking for dsymutil... dsymutil
checking for nmedit... nmedit
checking for lipo... lipo
checking for otool... otool
checking for otool64... no
checking for -single_module linker flag... yes
checking for -exported_symbols_list linker flag... yes
checking for -force_load linker flag... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if clang supports -fno-rtti -fno-exceptions... yes
checking for clang option to produce PIC... -fno-common -DPIC
checking if clang PIC flag -fno-common -DPIC works... yes
checking if clang static flag -static works... no
checking if clang supports -c -o file.o... yes
checking if clang supports -c -o file.o... (cached) yes
checking whether the clang linker (/nix/store/7b29a419d9z9zxrh7n7ran0a1jxpz7ky-clang-wrapper-3.6.1/bin/ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin14.4.0 dyld
checking how to hardcode library paths into programs... immediate
checking for dlopen in -ldl... yes
checking whether a program can dlopen itself... yes
checking whether a statically linked program can dlopen itself... yes
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking how to run the C++ preprocessor... clang++ -E
checking for ld used by clang++... /nix/store/7b29a419d9z9zxrh7n7ran0a1jxpz7ky-clang-wrapper-3.6.1/bin/ld
checking if the linker (/nix/store/7b29a419d9z9zxrh7n7ran0a1jxpz7ky-clang-wrapper-3.6.1/bin/ld) is GNU ld... no
checking whether the clang++ linker (/nix/store/7b29a419d9z9zxrh7n7ran0a1jxpz7ky-clang-wrapper-3.6.1/bin/ld) supports shared libraries... yes
checking for clang++ option to produce PIC... -fno-common -DPIC
checking if clang++ PIC flag -fno-common -DPIC works... yes
checking if clang++ static flag -static works... no
checking if clang++ supports -c -o file.o... yes
checking if clang++ supports -c -o file.o... (cached) yes
checking whether the clang++ linker (/nix/store/7b29a419d9z9zxrh7n7ran0a1jxpz7ky-clang-wrapper-3.6.1/bin/ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin14.4.0 dyld
checking how to hardcode library paths into programs... immediate
checking ltdl.h usability... yes
checking ltdl.h presence... yes
checking for ltdl.h... yes
checking for lt_dladvise_init in -lltdl... yes
checking for ANSI C header files... (cached) yes
checking for arpa/inet.h... yes
checking for glob.h... yes
checking for grp.h... yes
checking for netdb.h... yes
checking for netinet/in.h... yes
checking for netinet/in_systm.h... yes
checking for netinet/tcp.h... yes
checking for poll.h... yes
checking for pwd.h... yes
checking for sched.h... yes
checking for sys/mman.h... yes
checking for sys/select.h... yes
checking for sys/socket.h... yes
checking for sys/wait.h... yes
checking for sys/uio.h... yes
checking for syslog.h... yes
checking for sys/dl.h... no
checking for dlfcn.h... (cached) yes
checking for linux/sockios.h... no
checking for sys/prctl.h... no
checking for sys/filio.h... yes
checking for windows.h... no
checking for winsock2.h... no
checking for ws2tcpip.h... no
checking for sys/atomic.h... no
checking for sys/ioctl.h... yes
checking for byteswap.h... no
checking for sys/syscall.h... yes
checking for sys/eventfd.h... no
checking for execinfo.h... yes
checking for langinfo.h... yes
checking for regex.h... yes
checking for pcreposix.h... no
checking for valgrind/memcheck.h... no
checking for netinet/ip.h... yes
checking sys/resource.h usability... yes
checking sys/resource.h presence... yes
checking for sys/resource.h... yes
checking sys/un.h usability... yes
checking sys/un.h presence... yes
checking for sys/un.h... yes
checking linux/input.h usability... no
checking linux/input.h presence... no
checking for linux/input.h... no
checking for an ANSI C-conforming const... yes
checking whether byte ordering is bigendian... no
checking for pid_t... yes
checking for size_t... yes
checking for ssize_t... yes
checking for off_t... yes
checking for uid_t in sys/types.h... yes
checking whether environ is declared... no
checking for SIGXCPU defined in signal.h... yes
checking for INADDR_NONE defined in netinet/in.h... yes
checking whether clang knows _Bool... yes
checking for thread local storage (TLS) class... __thread
checking whether pthreads work with -pthread... yes
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking if more special flags are required for pthreads... -D_THREAD_SAFE
checking for PTHREAD_PRIO_INHERIT... yes
checking for library containing pow... none required
checking for library containing sched_setscheduler... no
checking for library containing dlopen... none required
checking for library containing shm_open... none required
checking for library containing inet_ntop... none required
checking for library containing timer_create... no
checking for library containing pthread_setaffinity_np... no
checking for library containing pthread_getname_np... none required
checking for library containing pthread_setname_np... none required
checking for library containing connect... none required
checking for library containing backtrace... none required
checking looking for Apple CoreService Framework... checking /Developer/Headers/FlatCarbon/CoreServices.h usability... no
checking /Developer/Headers/FlatCarbon/CoreServices.h presence... no
checking for /Developer/Headers/FlatCarbon/CoreServices.h... no
checking /System/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h usability... no
checking /System/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h presence... no
checking for /System/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h... no
configure: error: CoreServices.h header file not found
builder for ‘/nix/store/dbxs3ccvk5yh6d733fwc27qa2qc0vvp7-libpulseaudio-6.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/ag29h7xi5l4h13vgkzyx4x7b0w9c8p92-mpd-0.19.9.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ag29h7xi5l4h13vgkzyx4x7b0w9c8p92-mpd-0.19.9.drv’ failed
```

After disabling libpulseaudio:

```
# building mpd
$ nix-env -iA nixpkgs.mpd
installing ‘mpd-0.19.9’
these derivations will be built:
  /nix/store/js7l400qnyismb73rj65xm6m5r2bs0dz-mpd-0.19.9.drv
building path(s) ‘/nix/store/93lx6935d2rg1sq0kc6yjs5dmf1gq6xc-mpd-0.19.9’
unpacking sources
unpacking source archive /nix/store/6mshfag3w1a5nyl0ci7x293vhc36njkb-mpd-0.19.9.tar.xz
source root is mpd-0.19.9
patching sources
configuring
configure flags: --disable-dependency-tracking --prefix=/nix/store/93lx6935d2rg1sq0kc6yjs5dmf1gq6xc-mpd-0.19.9 --disable-alsa --enable-flac --enable-vorbis --enable-vorbis-encoder --disable-mad --enable-mikmod --enable-id3 --enable-shout --enable-sqlite --enable-curl --enable-audiofile --enable-bzip2 --enable-ffmpeg --enable-fluidsynth --enable-zzip --enable-lsr --enable-mms --enable-mpg123 --enable-aac --disable-pulse --disable-jack --enable-osx --enable-icu --enable-gme --disable-libmpdclient --enable-opus --enable-debug 
checking for a BSD-compatible install... /nix/store/ymf7864yh4xpf2f4c2qw94aa11x95pbf-coreutils-8.23/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/ymf7864yh4xpf2f4c2qw94aa11x95pbf-coreutils-8.23/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether make supports nested variables... (cached) yes
checking for style of include used by make... GNU
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking whether clang understands -c and -o together... yes
checking dependency style of clang... none
checking for clang option to accept ISO C99... none needed
checking whether we are using the GNU C++ compiler... yes
checking whether clang++ accepts -g... yes
checking dependency style of clang++... none
checking for ranlib... ranlib
checking for ar... ar
checking whether make sets $(MAKE)... (cached) yes
checking for pkg-config... /nix/store/im3awpikais2v7wls5vndrh3lpg0phzj-pkg-config-0.28/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking build system type... x86_64-apple-darwin14.4.0
checking host system type... x86_64-apple-darwin14.4.0
checking if g++ supports C++0x features without additional flags... no
checking if g++ supports C++0x features with -std=c++0x... yes
checking if g++ supports C++0x features with -std=gnu++0x... yes
checking for library containing clock_gettime... no
checking for library containing syslog... none required
checking for library containing socket... none required
checking for library containing gethostbyname... none required
checking for getpwnam_r... yes
checking for getpwuid_r... yes
checking for strndup... yes
checking for library containing exp... none required
checking how to run the C preprocessor... clang -E
checking for grep that handles long lines and -e... /nix/store/g7xqfanl0pcrgyrk6jjvfn1r084pdlm3-gnugrep-2.21/bin/grep
checking for egrep... /nix/store/g7xqfanl0pcrgyrk6jjvfn1r084pdlm3-gnugrep-2.21/bin/grep -E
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
checking locale.h usability... yes
checking locale.h presence... yes
checking for locale.h... yes
checking valgrind/memcheck.h usability... no
checking valgrind/memcheck.h presence... no
checking for valgrind/memcheck.h... no
checking sys/prctl.h usability... no
checking sys/prctl.h presence... no
checking for sys/prctl.h... no
checking if compiler needs -Werror to reject unknown flags... yes
checking whether pthreads work with -pthread... yes
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking if more special flags are required for pthreads... -D_THREAD_SAFE
checking for PTHREAD_PRIO_INHERIT... yes
checking for pthread_setname_np in -lpthread... yes
checking for poll... yes
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking for boostlib >= 1.46... yes
checking for ICU... yes
checking for GLIB... yes
checking for ipv6... yes
checking for struct ucred... no
checking for getpeereid... yes
checking for EXPAT... no
configure: WARNING: expat not found -- disabling expat XML parser
checking for inotify_init... no
checking for inotify_init1... no
checking tcpd.h usability... no
checking tcpd.h presence... no
checking for tcpd.h... no
configure: WARNING: libwrap not found -- disabling libwrap
checking for ID3TAG... yes
checking for AVAHI... no
configure: WARNING: avahi-client not found -- disabling avahi client library
checking dns_sd.h usability... yes
checking dns_sd.h presence... yes
checking for dns_sd.h... yes
checking for DNSServiceRegister in -ldns_sd... no
checking for SQLITE... yes
checking for SAMPLERATE... yes
checking for SOXR... no
configure: WARNING: libsoxr not found -- disabling libsoxr resampler
checking for CURL... yes
checking for SMBCLIENT... no
checking for smbc_init in -lsmbclient... no
configure: WARNING: libsmbclient not found -- disabling smbclient input plugin
checking for NFS... no
configure: WARNING: libnfs not found -- disabling NFS input plugin
checking for YAJL... no
checking for yajl_parse_complete in -lyajl... no
configure: WARNING: libyajl not found -- disabling soundcloud.com support
checking for CDIO_PARANOIA... no
configure: WARNING: libcdio_paranoia not found -- disabling libcdio_paranoia audio CD library
checking for MMS... yes
checking for ZLIB... yes
configure: auto-detected zlib support
checking for BZ2_bzDecompressInit in -lbz2... yes
checking for bzip2... /nix/store/a3gql1vgvmn9qc2v5vrf6q2jb6395gjk-bzip2-1.0.6/bin/bzip2
configure: WARNING: expat disabled -- disabling UPnP
checking for ZZIP... yes
checking for zip... no
checking for ADPLUG... no
configure: WARNING: libadplug not found -- disabling AdPlug decoder plugin
checking for AUDIOFILE... yes
checking faad.h usability... yes
checking faad.h presence... yes
checking for faad.h... yes
checking whether FAAD2_VERSION is declared... yes
checking for NeAACDecInit2 in -lfaad... yes
checking that FAAD2 can even be used... yes
checking for FFMPEG... yes
checking for FLAC... yes
checking for FLUIDSYNTH... yes
checking for GME... yes
checking for SHOUT... yes
checking for MPG123... yes
checking for libmikmod-config... /nix/store/0lj2j1zp90q5l72hbw6hr0cp0biy41kh-libmikmod-3.3.7/bin/libmikmod-config
checking for MODPLUG... no
configure: WARNING: libmodplug not found -- disabling modplug decoder plugin
checking for OPUS... yes
checking for SNDFILE... no
configure: WARNING: libsndfile not found -- disabling libsndfile decoder plugin
checking for mpc_demux_init in -lmpcdec... no
configure: WARNING: libmpcdec not found -- disabling mpcdec
checking for VORBIS... yes
checking for main in -lsidplay2... no
configure: WARNING: libsidplay2 not found -- disabling sidplay decoder plugin
checking for WAVPACK... no
configure: WARNING: libwavpack not found -- disabling WavPack decoder plugin
checking for WildMidi_Init in -lWildMidi... no
configure: WARNING: libwildmidi not found -- disabling wildmidi
checking for SHINE... no
configure: WARNING: libshine not found -- disabling shine encoder
checking for VORBISENC... yes
checking for lame_init in -lmp3lame... no
configure: WARNING: libmp3lame not found -- disabling libmp3lame
checking for TWOLAME... no
configure: WARNING: libtwolame not found -- disabling TwoLAME encoder
checking for ROAR... no
configure: WARNING: libroar not found -- disabling ROAR output plugin
checking for mkfifo... yes
checking for AO... no
configure: WARNING: libao not found -- disabling libao output plugin
checking OpenAL/al.h usability... yes
checking OpenAL/al.h presence... yes
checking for OpenAL/al.h... yes
checking OpenAL/alc.h usability... yes
checking OpenAL/alc.h presence... yes
checking for OpenAL/alc.h... yes
configure: auto-detected OpenAL output plugin
checking sys/soundcard.h usability... no
checking sys/soundcard.h presence... no
checking for sys/soundcard.h... no
configure: WARNING: Soundcard headers not found -- disabling OSS support
checking whether C compiler accepts -fvisibility=hidden... yes
checking whether C compiler accepts -ffast-math... yes
checking whether C compiler accepts -ftree-vectorize... yes
checking whether C++ compiler accepts -fvisibility=hidden... yes
checking whether C++ compiler accepts -fno-threadsafe-statics... yes
checking whether C++ compiler accepts -fmerge-all-constants... yes
checking whether C++ compiler accepts -fno-exceptions... yes
checking whether C++ compiler accepts -fno-rtti... yes
checking whether C++ compiler accepts -ffast-math... yes
checking whether C++ compiler accepts -ftree-vectorize... yes
checking whether C compiler accepts -Wall... yes
checking whether C compiler accepts -Wextra... yes
checking whether C compiler accepts -Wmissing-prototypes... yes
checking whether C compiler accepts -Wshadow... yes
checking whether C compiler accepts -Wpointer-arith... yes
checking whether C compiler accepts -Wstrict-prototypes... yes
checking whether C compiler accepts -Wcast-qual... yes
checking whether C compiler accepts -Wwrite-strings... yes
checking whether C compiler accepts -pedantic... yes
checking whether C++ compiler accepts -Wall... yes
checking whether C++ compiler accepts -Wextra... yes
checking whether C++ compiler accepts -Wmissing-declarations... yes
checking whether C++ compiler accepts -Wshadow... yes
checking whether C++ compiler accepts -Wpointer-arith... yes
checking whether C++ compiler accepts -Wcast-qual... yes
checking whether C++ compiler accepts -Wwrite-strings... yes
checking whether C++ compiler accepts -Wsign-compare... yes

########### MPD CONFIGURATION ############

Archive support:
    (+bzip2) (-ISO9660) (+ZIP) 
Autodiscovery support:
    (-Avahi) (+Bonjour) 
Client support:
    (+IPv6) (+TCP) (+UNIX Domain Sockets) 
Storage support:
    (-NFS) (-SMB) 
File format support:
    (+AAC) (-AdPlug) (+DSD) (-C64 SID) (+FFMPEG) (+FLAC) (+FluidSynth) (+GME) 
    (-libsndfile) (+MikMod) (-MODPLUG) (-MAD) (+MPG123) (-Musepack) 
    (+Opus) (-OggTremor) (+OggVorbis) (+WAVE) (-WavPack) (-WildMidi) 
Other features:
    (+libsamplerate) (-libsoxr) (-libmpdclient) (-inotify) (+SQLite) 
Metadata support:
    (+ID3) 
Playback support:
    (-ALSA) (+FIFO) (+File Recorder) (+HTTP Daemon) (-JACK) 
    (-libao) (-OSS) (+OpenAL) (+OS X) (-Pipeline) 
    (-PulseAudio) (-ROAR) (+SHOUTcast) (-Solaris) (-WinMM) 
Streaming encoder support:
    (+FLAC) (-LAME) (-Shine) (+Ogg Vorbis) (+Opus) (-TwoLAME) (+WAVE) 
Streaming support:
    (-CDIO_PARANOIA) (+CURL) (-SMBCLIENT) (-Soundcloud) 
    (+MMS) 
Event loop:
    poll

##########################################

Generating files needed for compilation
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating doc/doxygen.conf
config.status: creating systemd/mpd.service
config.status: creating config.h
config.status: executing depfiles commands
MPD is ready for compilation, type "make" to begin.
building
make flags: SHELL=/nix/store/sl3scf6za8b9bpr4ynfkfh6sqn3rcdvl-bash-4.3-p33/bin/bash    
make  all-am
make[1]: Entering directory '/private/var/folders/88/87xff5j51sq8j41rw21lw6200000gn/T/nix-build-mpd-0.19.9.drv-0/mpd-0.19.9'
clang++ -DHAVE_CONFIG_H -I.  -I./src -D_REENTRANT -isystem /nix/store/hgmi6lhgds4r9cwh1bifyzjcwdj43af8-glib-2.44.0/include/glib-2.0 -isystem /nix/store/hgmi6lhgds4r9cwh1bifyzjcwdj43af8-glib-2.44.0/lib/glib-2.0/include  -DSYSTEM_CONFIG_FILE_LOCATION='"/nix/store/93lx6935d2rg1sq0kc6yjs5dmf1gq6xc-mpd-0.19.9/etc/mpd.conf"'    -I/nix/store/57hmqg5jhhwgfxcv7mq2fjcivgz1qmpp-sqlite-3.8.10.2/include   -std=gnu++0x -D_THREAD_SAFE -pthread -g -O2 -fvisibility=hidden -fno-threadsafe-statics -fmerge-all-constants -fno-exceptions -fno-rtti -ffast-math -ftree-vectorize -Wall -Wextra -Wmissing-declarations -Wshadow -Wpointer-arith -Wcast-qual -Wwrite-strings -Wsign-compare -c -o src/output/libmpd_a-Registry.o `test -f 'src/output/Registry.cxx' || echo './'`src/output/Registry.cxx
clang++ -DHAVE_CONFIG_H -I.  -I./src -D_REENTRANT -isystem /nix/store/hgmi6lhgds4r9cwh1bifyzjcwdj43af8-glib-2.44.0/include/glib-2.0 -isystem /nix/store/hgmi6lhgds4r9cwh1bifyzjcwdj43af8-glib-2.44.0/lib/glib-2.0/include  -DSYSTEM_CONFIG_FILE_LOCATION='"/nix/store/93lx6935d2rg1sq0kc6yjs5dmf1gq6xc-mpd-0.19.9/etc/mpd.conf"'    -I/nix/store/57hmqg5jhhwgfxcv7mq2fjcivgz1qmpp-sqlite-3.8.10.2/include   -std=gnu++0x -D_THREAD_SAFE -pthread -g -O2 -fvisibility=hidden -fno-threadsafe-statics -fmerge-all-constants -fno-exceptions -fno-rtti -ffast-math -ftree-vectorize -Wall -Wextra -Wmissing-declarations -Wshadow -Wpointer-arith -Wcast-qual -Wwrite-strings -Wsign-compare -c -o src/output/libmpd_a-MultipleOutputs.o `test -f 'src/output/MultipleOutputs.cxx' || echo './'`src/output/MultipleOutputs.cxx
clang++ -DHAVE_CONFIG_H -I.  -I./src -D_REENTRANT -isystem /nix/store/hgmi6lhgds4r9cwh1bifyzjcwdj43af8-glib-2.44.0/include/glib-2.0 -isystem /nix/store/hgmi6lhgds4r9cwh1bifyzjcwdj43af8-glib-2.44.0/lib/glib-2.0/include  -DSYSTEM_CONFIG_FILE_LOCATION='"/nix/store/93lx6935d2rg1sq0kc6yjs5dmf1gq6xc-mpd-0.19.9/etc/mpd.conf"'    -I/nix/store/57hmqg5jhhwgfxcv7mq2fjcivgz1qmpp-sqlite-3.8.10.2/include   -std=gnu++0x -D_THREAD_SAFE -pthread -g -O2 -fvisibility=hidden -fno-threadsafe-statics -fmerge-all-constants -fno-exceptions -fno-rtti -ffast-math -ftree-vectorize -Wall -Wextra -Wmissing-declarations -Wshadow -Wpointer-arith -Wcast-qual -Wwrite-strings -Wsign-compare -c -o src/output/libmpd_a-OutputThread.o `test -f 'src/output/OutputThread.cxx' || echo './'`src/output/OutputThread.cxx
clang++ -DHAVE_CONFIG_H -I.  -I./src -D_REENTRANT -isystem /nix/store/hgmi6lhgds4r9cwh1bifyzjcwdj43af8-glib-2.44.0/include/glib-2.0 -isystem /nix/store/hgmi6lhgds4r9cwh1bifyzjcwdj43af8-glib-2.44.0/lib/glib-2.0/include  -DSYSTEM_CONFIG_FILE_LOCATION='"/nix/store/93lx6935d2rg1sq0kc6yjs5dmf1gq6xc-mpd-0.19.9/etc/mpd.conf"'    -I/nix/store/57hmqg5jhhwgfxcv7mq2fjcivgz1qmpp-sqlite-3.8.10.2/include   -std=gnu++0x -D_THREAD_SAFE -pthread -g -O2 -fvisibility=hidden -fno-threadsafe-statics -fmerge-all-constants -fno-exceptions -fno-rtti -ffast-math -ftree-vectorize -Wall -Wextra -Wmissing-declarations -Wshadow -Wpointer-arith -Wcast-qual -Wwrite-strings -Wsign-compare -c -o src/output/libmpd_a-Domain.o `test -f 'src/output/Domain.cxx' || echo './'`src/output/Domain.cxx
clang++ -DHAVE_CONFIG_H -I.  -I./src -D_REENTRANT -isystem /nix/store/hgmi6lhgds4r9cwh1bifyzjcwdj43af8-glib-2.44.0/include/glib-2.0 -isystem /nix/store/hgmi6lhgds4r9cwh1bifyzjcwdj43af8-glib-2.44.0/lib/glib-2.0/include  -DSYSTEM_CONFIG_FILE_LOCATION='"/nix/store/93lx6935d2rg1sq0kc6yjs5dmf1gq6xc-mpd-0.19.9/etc/mpd.conf"'    -I/nix/store/57hmqg5jhhwgfxcv7mq2fjcivgz1qmpp-sqlite-3.8.10.2/include   -std=gnu++0x -D_THREAD_SAFE -pthread -g -O2 -fvisibility=hidden -fno-threadsafe-statics -fmerge-all-constants -fno-exceptions -fno-rtti -ffast-math -ftree-vectorize -Wall -Wextra -Wmissing-declarations -Wshadow -Wpointer-arith -Wcast-qual -Wwrite-strings -Wsign-compare -c -o src/output/libmpd_a-OutputControl.o `test -f 'src/output/OutputControl.cxx' || echo './'`src/output/OutputControl.cxx
clang++ -DHAVE_CONFIG_H -I.  -I./src -D_REENTRANT -isystem /nix/store/hgmi6lhgds4r9cwh1bifyzjcwdj43af8-glib-2.44.0/include/glib-2.0 -isystem /nix/store/hgmi6lhgds4r9cwh1bifyzjcwdj43af8-glib-2.44.0/lib/glib-2.0/include  -DSYSTEM_CONFIG_FILE_LOCATION='"/nix/store/93lx6935d2rg1sq0kc6yjs5dmf1gq6xc-mpd-0.19.9/etc/mpd.conf"'    -I/nix/store/57hmqg5jhhwgfxcv7mq2fjcivgz1qmpp-sqlite-3.8.10.2/include   -std=gnu++0x -D_THREAD_SAFE -pthread -g -O2 -fvisibility=hidden -fno-threadsafe-statics -fmerge-all-constants -fno-exceptions -fno-rtti -ffast-math -ftree-vectorize -Wall -Wextra -Wmissing-declarations -Wshadow -Wpointer-arith -Wcast-qual -Wwrite-strings -Wsign-compare -c -o src/output/libmpd_a-OutputState.o `test -f 'src/output/OutputState.cxx' || echo './'`src/output/OutputState.cxx
clang++ -DHAVE_CONFIG_H -I.  -I./src -D_REENTRANT -isystem /nix/store/hgmi6lhgds4r9cwh1bifyzjcwdj43af8-glib-2.44.0/include/glib-2.0 -isystem /nix/store/hgmi6lhgds4r9cwh1bifyzjcwdj43af8-glib-2.44.0/lib/glib-2.0/include  -DSYSTEM_CONFIG_FILE_LOCATION='"/nix/store/93lx6935d2rg1sq0kc6yjs5dmf1gq6xc-mpd-0.19.9/etc/mpd.conf"'    -I/nix/store/57hmqg5jhhwgfxcv7mq2fjcivgz1qmpp-sqlite-3.8.10.2/include   -std=gnu++0x -D_THREAD_SAFE -pthread -g -O2 -fvisibility=hidden -fno-threadsafe-statics -fmerge-all-constants -fno-exceptions -fno-rtti -ffast-math -ftree-vectorize -Wall -Wextra -Wmissing-declarations -Wshadow -Wpointer-arith -Wcast-qual -Wwrite-strings -Wsign-compare -c -o src/output/libmpd_a-OutputPrint.o `test -f 'src/output/OutputPrint.cxx' || echo './'`src/output/OutputPrint.cxx
In file included from src/output/OutputPrint.cxx:29:
In file included from ./src/client/Client.hxx:30:
In file included from include/boost/intrusive/list.hpp:24:
In file included from include/boost/intrusive/list_hook.hpp:25:
include/boost/intrusive/circular_list_algorithms.hpp:478:16: error: cannot use 'throw' with exceptions disabled
               throw;
               ^
1 error generated.
Makefile:8918: recipe for target 'src/output/libmpd_a-OutputPrint.o' failed
make[1]: *** [src/output/libmpd_a-OutputPrint.o] Error 1
make[1]: Leaving directory '/private/var/folders/88/87xff5j51sq8j41rw21lw6200000gn/T/nix-build-mpd-0.19.9.drv-0/mpd-0.19.9'
Makefile:4285: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/js7l400qnyismb73rj65xm6m5r2bs0dz-mpd-0.19.9.drv’ failed with exit code 2
error: build of ‘/nix/store/js7l400qnyismb73rj65xm6m5r2bs0dz-mpd-0.19.9.drv’ failed
```

I'm no expert in c++ but quick googling shows that exceptions are disabled by default when building with xcode toolchain.

On a side note, which way is proper to manage [dependencies](https://github.com/NixOS/nixpkgs/blob/49791a4dd46a604f04e3bdfdd9e3f513d9b6f389/pkgs/servers/mpd/default.nix#L2-L25)? I'm editing expression in `~/.nix-defexpr` but not sure if that is the right way.

I'm using OS X 10.10.4, nix-env 1.9, nixpkgs from master HEAD.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8880
