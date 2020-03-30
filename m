From: "alciono" <alciono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gucharmap not building during nixos-rebuild
Date: Mon, 30 Mar 2020 11:09:01 +0000
Message-ID: <83767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83767
X-GitHub-Login: alciono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description**
nixos-rebuild switch doesn't work. gucharmap not building properly seems to be the cause of it.
Can't see any mention of gucharmap in /etc/nixos/configuration.nix to deal with... trying to figure out what packages need it to remove them from config before retrying rebuild.

**To Reproduce**
Steps to reproduce the behavior:
1. nixos-rebuild switch

**Expected behavior**
 nixos-rebuild switch finalizing without any error!

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.23, NixOS, 20.09pre218482.3320a06049f (Nightingale)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre217537.d96bd3394b7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

**Complete nixos.rebuild LogList**

building Nix...
building the system configuration...
trace: warning: In file /etc/nixos/configuration.nix
a list is being assigned to the option config.boot.initrd.luks.devices.
This will soon be an error as type loaOf is deprecated.
See https://github.com/NixOS/nixpkgs/pull/63103 for more information.
Do
  boot.initrd.luks.devices =
    { cdisk = {...}; hdd2 = {...}; hdd3 = {...}; }
instead of
  boot.initrd.luks.devices =
    [ { name = "cdisk"; ...} { name = "hdd2"; ...} { name = "hdd3"; ...} ]

trace: warning: The option `boot.earlyVconsoleSetup' defined in `/etc/nixos/configuration.nix' has been renamed to `console.earlySetup'.
trace: warning: The option `i18n.consoleKeyMap' defined in `/etc/nixos/configuration.nix' has been renamed to `console.keyMap'.
trace: warning: The option `i18n.consoleFont' defined in `/etc/nixos/configuration.nix' has been renamed to `console.font'.
these derivations will be built:
  /nix/store/gi2q82rz97g4hczyqdl4pcqrjqgbcgg3-virtualbox-6.1.4.drv
  /nix/store/0q761mpawc9ryq34kn70rvlm1waqi4cc-virtualbox-modules-6.1.4-5.4.25.drv
  /nix/store/1zck91qqvc8aycydaarxna45mc5i4fm5-linux-5.4.25-modules.drv
  /nix/store/2fcf6x1asv7nd2rxfx3z9x4dgxacijgx-gucharmap-12.0.1.drv
  /nix/store/synw2sc82pw45vnn173knnyl5rwqsry6-mate-applets-1.24.0.drv
  /nix/store/ffc78pab7lb88cxym79agzshirz5kmgz-system-path.drv
  /nix/store/2nzd7v8vzf3wyjcqm32sj7iybf0mqsvn-dbus-1.drv
  /nix/store/b3wn5qxhsrjbrd5hahlcha7yqadlh0yw-xsession.drv
  /nix/store/5cwnc2zn9yqbm0v9d6zv8q66n1cnzamr-mate-xsession.drv
  /nix/store/zjhpf38brmlr8jxmfj739xh5sb7j0j8r-xsession.drv
  /nix/store/6icy21b8r1r73ahs5ziqsaimxjc02yka-Enlightenment+icewm-xsession.drv
  /nix/store/bq37j715rg59b7ws70c9jhsd3s6cpsv8-xsession.drv
  /nix/store/6l65axw87f4k5gcwcwaf2fk3793rxlqi-Enlightenment+i3-xsession.drv
  /nix/store/7xw0flir939a45rpl43aa60hv1al4qxr-xsession.drv
  /nix/store/88ghhgb388ifmjfssiv520xkf7dgma0i-xsession.drv
  /nix/store/cqgl4n9vgmpgji5fpvcaiqb42y6cppff-xsession.drv
  /nix/store/9355a4nx5mwmf4wx8zjzcza12kvv51ip-mate+openbox-xsession.drv
  /nix/store/sgg92ydyxyivgj1c2vmw0lpdx3qaq7bf-xsession.drv
  /nix/store/ak1q111ibdmg51087wqd27h7m2h1hzz1-mate+i3-xsession.drv
  /nix/store/irzlnp0kyymmyln169fazjk4qajgvprb-Enlightenment+fvwm-xsession.drv
  /nix/store/a6wyl43wcfi3q3qd1wk8yd1zdc3ng5mk-xsession.drv
  /nix/store/jz8z9d5wzggsd320sqbddbs7f1594ww3-mate+fvwm-xsession.drv
  /nix/store/blqi2kygpmykcdjk6y1agmw377dkgh3c-xsession.drv
  /nix/store/ma0bsqd47izd3js19r87kscga61973s2-Enlightenment+openbox-xsession.drv
  /nix/store/p1y3h7256xvj7hf7vpcgzzjkyqaaw5p0-xsession.drv
  /nix/store/q6xsxjg8zcwc5cdb1464fgfd21874bx4-mate+twm-xsession.drv
  /nix/store/ffjnwwf5ka02dr8017clbgyi98rwmawp-xsession.drv
  /nix/store/rp6w55nfcqgg9pgrrzsjbrz98xkjp2z2-Enlightenment+twm-xsession.drv
  /nix/store/sws9wiibm496k6vbpknq7c0iwz3sn8d9-Enlightenment-xsession.drv
  /nix/store/lmb917a5gi05pwk3vi0ppkx280r4dhrm-xsession.drv
  /nix/store/xs5ibsi3m5hki8fjjjl1byxjkd34jz3n-mate+icewm-xsession.drv
  /nix/store/v58c01wn1axrx43xrqw6284i2ygawkcs-desktops.drv
  /nix/store/gcfa1hix2zs3mjkcvs011v21pfs0a6xq-xserver-wrapper.drv
  /nix/store/99b4f9rpl2hc0bakxzhb06vkvayfg7ff-lightdm.conf.drv
  /nix/store/az6l34i3d9l4r7lkyw0amkl6ans92wyi-unit-display-manager.service.drv
  /nix/store/p37kcibrsvh8c9fryrc3m49dxzmjlgmb-unit-dbus.service.drv
  /nix/store/qsdl20wh477j04p1zfdzzfzpcn4sm2fg-unit-polkit.service.drv
  /nix/store/wizdldxmshk4nk6mgg9a92n9jdafp1fl-unit-systemd-fsck-.service.drv
  /nix/store/xi5hfx07api50w8nz9iajg4y4nrxh1ky-unit-accounts-daemon.service.drv
  /nix/store/c12n8h79899mr9pw3gv95yglw67m146a-system-units.drv
  /nix/store/gqh7havvf0y0pd2y65iln2kpr10h05zw-kernel-modules.drv
  /nix/store/ll975pkhhmj93l5gmkc80w1syvpk03a0-linux-5.4.25-modules-shrunk.drv
  /nix/store/npxzrqzv3hb0sdmxkjihf4fm87x1hk9k-stage-1-init.sh.drv
  /nix/store/mz5bcrrnl6m7k89rixkrk27d39jcllvj-initrd-linux-5.4.25.drv
  /nix/store/xlq2dlmvqhmss50l0cixl9bfp3hyjwdr-system-crontab.drv
  /nix/store/l7dalm3fvg68c8jgb3m2j4nkvacy6far-crontabs.drv
  /nix/store/w3cp0ylw2dm1k1rr97z3kq1d38wwfd51-unit-dbus.service.drv
  /nix/store/ran2gkhxqm9sxlqsrvp498phlb13rnis-user-units.drv
  /nix/store/w7kvb2sb04n22majm71c0vz9vzd7mx47-etc.drv
  /nix/store/ha09qp2in6zap91vsg8i69gchrnvlafy-nixos-system-bx26-20.09pre217537.d96bd3394b7.drv
building '/nix/store/2fcf6x1asv7nd2rxfx3z9x4dgxacijgx-gucharmap-12.0.1.drv'...
building '/nix/store/gi2q82rz97g4hczyqdl4pcqrjqgbcgg3-virtualbox-6.1.4.drv'...
unpacking sources
unpacking source archive /nix/store/b4x1dni1yhql8pzzrjdibrhq4qhf3iq8-source
source root is source
patching sources
applying patch /nix/store/75m8xp3ky80bd4vip0dj7lf7vdj3s1nr-update-to-unicode-12.1.patch
patching file gucharmap/Makefile.am
patching file gucharmap/gucharmap-unicode-info.h
patching file gucharmap/gucharmap-window.c
patching script interpreter paths in gucharmap/gen-guch-unicode-tables.pl
gucharmap/gen-guch-unicode-tables.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/ch582glklkdav50j0rrslkimm7i1zy7z-perl-5.30.1/bin/perl"
configuring
autoreconf: Entering directory `.'
autoreconf: configure.ac: not using Gettext
unpacking sources
unpacking source archive /nix/store/29yi8k699ydh9n79pl1big51zjycmgpc-VirtualBox-6.1.4.tar.bz2
autoreconf: running: aclocal --force -I m4 ${ACLOCAL_FLAGS}
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in '.'.
libtoolize: copying file './ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
autoreconf: running: /nix/store/542b8lqvvn2ixy25kcm43i2i3bhl4cdg-autoconf-2.69/bin/autoconf --force
autoreconf: running: /nix/store/542b8lqvvn2ixy25kcm43i2i3bhl4cdg-autoconf-2.69/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:53: installing './compile'
configure.ac:57: installing './config.guess'
configure.ac:57: installing './config.sub'
configure.ac:45: installing './install-sh'
configure.ac:45: installing './missing'
docs/reference/Makefile.am:47: warning: 'INCLUDES' is the old name for 'AM_CPPFLAGS' (or '*_CPPFLAGS')
gucharmap/Makefile.am: installing './depcomp'
autoreconf: Leaving directory `.'
/build/source
fixing libtool script ./ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/1x5hyawyhj2vsy0rzbzgnr52mpqh0d2w-gucharmap-12.0.1 --bindir=/nix/store/1x5hyawyhj2vsy0rzbzgnr52mpqh0d2w-gucharmap-12.0.1/bin --sbindir=/nix/store/1x5hyawyhj2vsy0rzbzgnr52mpqh0d2w-gucharmap-12.0.1/sbin --includedir=/nix/store/685k40h427msyrhg1l2xqkm6w77pz2pp-gucharmap-12.0.1-dev/include --oldincludedir=/nix/store/685k40h427msyrhg1l2xqkm6w77pz2pp-gucharmap-12.0.1-dev/include --mandir=/nix/store/1x5hyawyhj2vsy0rzbzgnr52mpqh0d2w-gucharmap-12.0.1/share/man --infodir=/nix/store/1x5hyawyhj2vsy0rzbzgnr52mpqh0d2w-gucharmap-12.0.1/share/info --docdir=/nix/store/1x5hyawyhj2vsy0rzbzgnr52mpqh0d2w-gucharmap-12.0.1/share/doc/gucharmap --libdir=/nix/store/4ih1jdyqdyci1g514391dpk9v295qvqh-gucharmap-12.0.1-lib/lib --libexecdir=/nix/store/4ih1jdyqdyci1g514391dpk9v295qvqh-gucharmap-12.0.1-lib/libexec --localedir=/nix/store/4ih1jdyqdyci1g514391dpk9v295qvqh-gucharmap-12.0.1-lib/share/locale --with-unicode-data=/nix/store/0l1binv1qx9vfg9dqyjjxr9vm20qp3g3-ucd+unihan/share/unicode --enable-gtk-doc
checking for a BSD-compatible install... /nix/store/hzvl3dvv8651iqlb5g6gq5hzjzmhjn7m-coreutils-8.31/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/hzvl3dvv8651iqlb5g6gq5hzjzmhjn7m-coreutils-8.31/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether make supports nested variables... (cached) yes
checking whether to enable maintainer-specific portions of Makefiles... yes
./configure: line 3100: GNOME_DEBUG_CHECK: command not found
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking whether gcc understands -c and -o together... yes
checking whether make supports the include directive... yes (GNU style)
checking dependency style of gcc... none
checking how to run the C preprocessor... gcc -E
checking for grep that handles long lines and -e... /nix/store/pmwf1fz03c5say5fnqk4m748rjb8kdy7-gnugrep-3.4/bin/grep
checking for egrep... /nix/store/pmwf1fz03c5say5fnqk4m748rjb8kdy7-gnugrep-3.4/bin/grep -E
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
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/9k90a16frvqdcxzkhxcjsi2qczv3i4x4-gnused-4.8/bin/sed
checking for fgrep... /nix/store/pmwf1fz03c5say5fnqk4m748rjb8kdy7-gnugrep-3.4/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-pc-linux-gnu file names to x86_64-pc-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-pc-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/hzvl3dvv8651iqlb5g6gq5hzjzmhjn7m-coreutils-8.31/bin/dd
checking how to truncate binary pipes... /nix/store/hzvl3dvv8651iqlb5g6gq5hzjzmhjn7m-coreutils-8.31/bin/dd bs=4096 count=1
./configure: line 7066: /usr/bin/file: No such file or directory
checking for mt... no
checking if : is a manifest tool... no
checking for dlfcn.h... yes
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking whether NLS is requested... yes
checking for intltool >= 0.40.0... 0.51.0 found
checking for intltool-update... /nix/store/didbxicjl9q3lh3iybxgf7pr3gyh1x54-intltool-0.51.0/bin/intltool-update
checking for intltool-merge... /nix/store/didbxicjl9q3lh3iybxgf7pr3gyh1x54-intltool-0.51.0/bin/intltool-merge
checking for intltool-extract... /nix/store/didbxicjl9q3lh3iybxgf7pr3gyh1x54-intltool-0.51.0/bin/intltool-extract
checking for xgettext... /nix/store/dsg776wmas4jvrclmv29dy96ylidq7wz-gettext-0.20.1/bin/xgettext
checking for msgmerge... /nix/store/dsg776wmas4jvrclmv29dy96ylidq7wz-gettext-0.20.1/bin/msgmerge
checking for msgfmt... /nix/store/dsg776wmas4jvrclmv29dy96ylidq7wz-gettext-0.20.1/bin/msgfmt
checking for gmsgfmt... /nix/store/dsg776wmas4jvrclmv29dy96ylidq7wz-gettext-0.20.1/bin/msgfmt
checking for perl... /nix/store/ch582glklkdav50j0rrslkimm7i1zy7z-perl-5.30.1/bin/perl
checking for perl >= 5.8.1... 5.30.1
checking for XML::Parser... ok
checking for itstool... itstool
checking for xmllint... xmllint
checking which gtk+ version to compile against... 3.0
checking for pkg-config... /nix/store/f6dakip9hyywfvwd23wnrh41fxl9p4yi-pkg-config-0.29.2/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking for
  glib-2.0 >= 2.32.0
  gio-2.0 >= 2.32.0
  gtk+-3.0 >= 3.4.0
  freetype2
... yes
checking for library containing dlsym... -ldl
checking for pkg-config... (cached) /nix/store/f6dakip9hyywfvwd23wnrh41fxl9p4yi-pkg-config-0.29.2/bin/pkg-config
checking pkg-config is at least version 0.16... yes
checking whether to build the charmap programme... yes
checking for bind_textdomain_codeset... yes
checking whether ln -s works... yes
checking for a sed that does not truncate output... (cached) /nix/store/9k90a16frvqdcxzkhxcjsi2qczv3i4x4-gnused-4.8/bin/sed
checking for glib-compile-resources... /nix/store/5mj5kkymfnkfdw6956n8nwxbxharcv8d-glib-2.62.5-dev/bin/glib-compile-resources
checking for desktop-file-validate... /nix/store/1xrc1gijw1jlwhkvmvd1g1qvbs2jgmkq-desktop-file-utils-0.24/bin/desktop-file-validate
checking for Unicode data... yes (from /nix/store/0l1binv1qx9vfg9dqyjjxr9vm20qp3g3-ucd+unihan/share/unicode)
checking for unzip... /nix/store/xgzwpz3znsdb3clmc0cnbnlp61qv9bcl-unzip-6.0/bin/unzip
checking for wget... false
checking for gsha512sum... no
checking for sha512sum... /nix/store/hzvl3dvv8651iqlb5g6gq5hzjzmhjn7m-coreutils-8.31/bin/sha512sum
checking locale.h usability... yes
checking locale.h presence... yes
checking for locale.h... yes
checking for LC_MESSAGES... yes
checking for CFPreferencesCopyAppValue... no
checking for CFLocaleCopyCurrent... no
checking libintl.h usability... yes
checking libintl.h presence... yes
checking for libintl.h... yes
checking for ngettext in libc... yes
checking for dgettext in libc... yes
checking for bind_textdomain_codeset... (cached) yes
checking for msgfmt... (cached) /nix/store/dsg776wmas4jvrclmv29dy96ylidq7wz-gettext-0.20.1/bin/msgfmt
checking for dcgettext... yes
checking if msgfmt accepts -c... yes
checking for gmsgfmt... (cached) /nix/store/dsg776wmas4jvrclmv29dy96ylidq7wz-gettext-0.20.1/bin/msgfmt
checking for xgettext... (cached) /nix/store/dsg776wmas4jvrclmv29dy96ylidq7wz-gettext-0.20.1/bin/xgettext
checking if gcc supports "-Wl,-Bsymbolic-functions" flag... yes
checking if gcc supports -Wall flag... yes
checking if gcc supports -Wextra flag... yes
checking if gcc supports -Wformat-nonliteral flag... yes
checking if gcc supports -Werror=format-security flag... yes
checking if gcc supports -Wsign-compare flag... yes
checking if gcc supports -Werror=implicit-function-declaration flag... yes
checking if gcc supports -Wpointer-arith flag... yes
checking if gcc supports -Wwrite-strings flag... yes
checking if gcc supports -Wstrict-prototypes flag... yes
checking if gcc supports -Waggregate-return flag... yes
checking if gcc supports -Wcast-align flag... yes
checking if gcc supports -Wimplicit flag... yes
checking if gcc supports -Wuninitialized flag... yes
checking if gcc supports -Wmissing-prototypes flag... yes
checking if gcc supports -Wmissing-declarations flag... yes
checking if gcc supports -Wnested-externs flag... yes
checking if gcc supports -Wpacked flag... yes
checking if gcc supports -Wmissing-format-attribute flag... yes
checking if gcc supports -Wshadow flag... yes
checking if gcc supports -Wstrict-aliasing=2 flag... yes
checking if gcc supports -Winit-self flag... yes
checking if gcc supports -Wunsafe-loop-optimizations flag... yes
checking if gcc supports -Wdeclaration-after-statement flag... yes
checking if gcc supports -Wold-style-definition flag... yes
checking if gcc supports -Wno-missing-field-initializers flag... yes
checking if gcc supports -Wno-unused-parameter flag... yes
checking if gcc supports -Wformat-signedness flag... yes
checking if gcc supports -fno-common flag... yes
checking if gcc supports -fno-strict-aliasing flag... yes
checking if gcc supports -Wno-switch-enum flag... yes
checking for gobject-introspection... yes
checking for gtk-doc... yes
checking for gtkdoc-check... gtkdoc-check.test
checking for gtkdoc-check... /nix/store/0l6i2ry188vvc6ng97kda4fskf0izrxz-gtk-doc-1.32/bin/gtkdoc-check
checking for gtkdoc-rebase... /nix/store/0l6i2ry188vvc6ng97kda4fskf0izrxz-gtk-doc-1.32/bin/gtkdoc-rebase
checking for gtkdoc-mkpdf... /nix/store/0l6i2ry188vvc6ng97kda4fskf0izrxz-gtk-doc-1.32/bin/gtkdoc-mkpdf
checking whether to build gtk-doc documentation... yes
checking for glib-2.0 >= 2.10.0 gobject-2.0  >= 2.10.0... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating gucharmap.desktop.in
config.status: creating gucharmap.nsi
config.status: creating gucharmap.spec
config.status: creating data/Makefile
config.status: creating docs/Makefile
config.status: creating docs/reference/Makefile
config.status: creating gucharmap/Makefile
config.status: creating gucharmap/gucharmap.gresource.xml
config.status: creating gucharmap/gucharmap.h
config.status: creating help/Makefile
config.status: creating pixmaps/Makefile
config.status: creating po/Makefile.in
config.status: creating gucharmap-2.90.pc
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
config.status: executing default-1 commands
config.status: executing po/stamp-it commands
building
build flags: SHELL=/nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/bash
Generating .gitignore
make  all-recursive
make[1]: Entering directory '/build/source'
Making all in po
make[2]: Entering directory '/build/source/po'
  MSGFMT af.gmo
  MSGFMT am.gmo
  MSGFMT ar.gmo
  MSGFMT as.gmo
  MSGFMT ast.gmo
  MSGFMT az.gmo
  MSGFMT be.gmo
  MSGFMT be@latin.gmo
  MSGFMT bg.gmo
  MSGFMT bn.gmo
  MSGFMT bn_IN.gmo
  MSGFMT br.gmo
  MSGFMT bs.gmo
  MSGFMT ca.gmo
  MSGFMT ca@valencia.gmo
  MSGFMT cs.gmo
  MSGFMT cy.gmo
  MSGFMT da.gmo
  MSGFMT de.gmo
  MSGFMT dz.gmo
  MSGFMT el.gmo
  MSGFMT en_CA.gmo
  MSGFMT en_GB.gmo
  MSGFMT en@shaw.gmo
  MSGFMT eo.gmo
  MSGFMT es.gmo
  MSGFMT et.gmo
  MSGFMT eu.gmo
  MSGFMT fa.gmo
  MSGFMT fi.gmo
  MSGFMT fr.gmo
  MSGFMT ga.gmo
  MSGFMT gl.gmo
  MSGFMT gu.gmo
  MSGFMT he.gmo
  MSGFMT hi.gmo
  MSGFMT hr.gmo
  MSGFMT hu.gmo
  MSGFMT id.gmo
  MSGFMT is.gmo
  MSGFMT it.gmo
  MSGFMT ja.gmo
  MSGFMT ka.gmo
  MSGFMT kk.gmo
  MSGFMT kn.gmo
  MSGFMT ko.gmo
  MSGFMT lt.gmo
  MSGFMT lv.gmo
  MSGFMT mai.gmo
  MSGFMT mi.gmo
  MSGFMT mk.gmo
  MSGFMT ml.gmo
  MSGFMT mn.gmo
  MSGFMT mr.gmo
  MSGFMT ms.gmo
  MSGFMT nb.gmo
  MSGFMT ne.gmo
  MSGFMT nl.gmo
  MSGFMT nn.gmo
  MSGFMT oc.gmo
  MSGFMT or.gmo
  MSGFMT pa.gmo
  MSGFMT pl.gmo
  MSGFMT pt.gmo
  MSGFMT pt_BR.gmo
  MSGFMT ro.gmo
  MSGFMT ru.gmo
  MSGFMT rw.gmo
  MSGFMT si.gmo
  MSGFMT sk.gmo
  MSGFMT sl.gmo
  MSGFMT sq.gmo
  MSGFMT sr.gmo
  MSGFMT sr@latin.gmo
  MSGFMT sv.gmo
  MSGFMT ta.gmo
  MSGFMT te.gmo
  MSGFMT tg.gmo
  MSGFMT th.gmo
  MSGFMT tr.gmo
  MSGFMT ug.gmo
  MSGFMT uk.gmo
  MSGFMT vi.gmo
  MSGFMT wa.gmo
  MSGFMT xh.gmo
  MSGFMT zh_CN.gmo
  MSGFMT zh_HK.gmo
  MSGFMT zh_TW.gmo
make[2]: Leaving directory '/build/source/po'
Making all in pixmaps
make[2]: Entering directory '/build/source/pixmaps'
Generating .gitignore
make[2]: Leaving directory '/build/source/pixmaps'
Making all in gucharmap
make[2]: Entering directory '/build/source/gucharmap'
  GEN      gucharmap-marshal.c
WARNING: Using --header and --body at the same time is deprecated; use --body --prototypes instead
INFO: Reading ./gucharmap-marshal.list...
  GEN      gucharmap-marshal.h
INFO: Reading ./gucharmap-marshal.list...
  GEN      gucharmap-resources.c
  GEN      gucharmap-resources.h
  GEN      gucharmap-type-builtins.c
  GEN      stamp-gucharmap-type-builtins.h
PROG_UNZIP=/nix/store/xgzwpz3znsdb3clmc0cnbnlp61qv9bcl-unzip-6.0/bin/unzip ./gen-guch-unicode-tables.pl 12.1.0 /nix/store/0l1binv1qx9vfg9dqyjjxr9vm20qp3g3-ucd+unihan/share/unicode && \
echo timestamp > stamp-unicode-data
processing /nix/store/0l1binv1qx9vfg9dqyjjxr9vm20qp3g3-ucd+unihan/share/unicode/UnicodeData.txt... done.
processing /nix/store/0l1binv1qx9vfg9dqyjjxr9vm20qp3g3-ucd+unihan/share/unicode/NamesList.txt... done.
processing /nix/store/0l1binv1qx9vfg9dqyjjxr9vm20qp3g3-ucd+unihan/share/unicode/Blocks.txt... done.
processing /nix/store/0l1binv1qx9vfg9dqyjjxr9vm20qp3g3-ucd+unihan/share/unicode/Scripts.txt... done.
processing /nix/store/0l1binv1qx9vfg9dqyjjxr9vm20qp3g3-ucd+unihan/share/unicode/DerivedAge.txt... done.
processing /nix/store/0l1binv1qx9vfg9dqyjjxr9vm20qp3g3-ucd+unihan/share/unicode/Unihan.zip......................................... done.
Generating .gitignore
make  all-am
make[3]: Entering directory '/build/source/gucharmap'
  CC       gucharmap-gucharmap-mini-fontsel.o
  CC       gucharmap-gucharmap-print-operation.o
gucharmap-print-operation.c: In function 'gucharmap_print_operation_init':
gucharmap-print-operation.c:277:35: warning: variable 'priv' set but not used [-Wunused-but-set-variable]
  277 |   GucharmapPrintOperationPrivate *priv;
      |                                   ^~~~
  CC       gucharmap-gucharmap-search-dialog.o
  CC       gucharmap-gucharmap-settings.o
  CC       gucharmap-gucharmap-window.o
  CC       gucharmap-main.o
  CC       gucharmap-gucharmap-resources.o
  CC       libgucharmap_2_90_la-gucharmap-block-chapters-model.lo
  CC       libgucharmap_2_90_la-gucharmap-block-codepoint-list.lo
  CC       libgucharmap_2_90_la-gucharmap-chapters-model.lo
  CC       libgucharmap_2_90_la-gucharmap-chapters-view.lo
  CC       libgucharmap_2_90_la-gucharmap-charmap.lo
gucharmap-charmap.c: In function 'set_details':
gucharmap-charmap.c:796:32: warning: format '%d' expects argument of type 'int', but argument 2 has type 'gunichar' {aka 'unsigned int'} [-Wformat=]
  796 |    temp = g_strdup_printf ("&#%d;", uc);
      |                               ~^    ~~
      |                                |    |
      |                                int  gunichar {aka unsigned int}
      |                               %d
  CC       libgucharmap_2_90_la-gucharmap-chartable-accessible.lo
source root is VirtualBox-6.1.4
gucharmap-chartable-accessible.c: In function 'gucharmap_chartable_accessible_ref_child':
gucharmap-chartable-accessible.c:113:13: warning: comparison of integer expressions of different signedness: 'int' and 'long unsigned int' [-Wsign-compare]
  113 |   if (index > UNICHAR_MAX)
      |             ^
In file included from /nix/store/5mj5kkymfnkfdw6956n8nwxbxharcv8d-glib-2.62.5-dev/include/glib-2.0/gobject/gbinding.h:29,
                 from /nix/store/5mj5kkymfnkfdw6956n8nwxbxharcv8d-glib-2.62.5-dev/include/glib-2.0/glib-object.h:23,
                 from /nix/store/5mj5kkymfnkfdw6956n8nwxbxharcv8d-glib-2.62.5-dev/include/glib-2.0/gio/gioenums.h:28,
                 from /nix/store/5mj5kkymfnkfdw6956n8nwxbxharcv8d-glib-2.62.5-dev/include/glib-2.0/gio/giotypes.h:28,
                 from /nix/store/5mj5kkymfnkfdw6956n8nwxbxharcv8d-glib-2.62.5-dev/include/glib-2.0/gio/gio.h:26,
                 from /nix/store/w9xdfwh0jq4vnqmjg0afas6zbcyg4bmm-gtk+3-3.24.14-dev/include/gtk-3.0/gdk/gdkapplaunchcontext.h:28,
                 from /nix/store/w9xdfwh0jq4vnqmjg0afas6zbcyg4bmm-gtk+3-3.24.14-dev/include/gtk-3.0/gdk/gdk.h:32,
                 from /nix/store/w9xdfwh0jq4vnqmjg0afas6zbcyg4bmm-gtk+3-3.24.14-dev/include/gtk-3.0/gtk/gtk.h:30,
                 from gucharmap-chartable-accessible.c:27:
/nix/store/5mj5kkymfnkfdw6956n8nwxbxharcv8d-glib-2.62.5-dev/include/glib-2.0/gobject/gobject.h:518:33: warning: returning 'GucharmapChartableCellAccessible *' {aka 'struct _GucharmapChartableCellAccessible *'} from a function with incompatible return type 'AtkObject *' {aka 'struct _AtkObject *'} [-Wincompatible-pointer-types]
  518 | #define g_object_ref(Obj)      ((__typeof__(Obj)) (g_object_ref) (Obj))
      |                                ~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
gucharmap-chartable-accessible.c:127:16: note: in expansion of macro 'g_object_ref'
  127 |         return g_object_ref (cell);
      |                ^~~~~~~~~~~~
gucharmap-chartable-accessible.c:137:33: warning: format '%X' expects argument of type 'unsigned int', but argument 2 has type 'int' [-Wformat=]
  137 |   name = g_strdup_printf("U+%4.4X %s", index, gucharmap_get_unicode_name (index));
      |                             ~~~~^      ~~~~~
      |                                 |      |
      |                                 |      int
      |                                 unsigned int
      |                             %4.4X
gucharmap-chartable-accessible.c:145:22: warning: cast between incompatible function types from 'void (*)(GucharmapChartableCellAccessible *)' {aka 'void (*)(struct _GucharmapChartableCellAccessible *)'} to 'void (*)(void *, GObject *)' {aka 'void (*)(void *, struct _GObject *)'} [-Wcast-function-type]
  145 |                      (GWeakNotify) cell_destroyed,
      |                      ^
gucharmap-chartable-accessible.c: In function 'gucharmap_chartable_accessible_finalize':
gucharmap-chartable-accessible.c:297:28: warning: cast between incompatible function types from 'void (*)(GucharmapChartableCellAccessible *)' {aka 'void (*)(struct _GucharmapChartableCellAccessible *)'} to 'void (*)(void *, GObject *)' {aka 'void (*)(void *, struct _GObject *)'} [-Wcast-function-type]
  297 |                            (GWeakNotify) cell_destroyed,
      |                            ^
gucharmap-chartable-accessible.c: In function 'gucharmap_chartable_accessible_get_type':
gucharmap-chartable-accessible.c:733:9: warning: cast between incompatible function types from 'void (*)(GucharmapChartableAccessibleClass *)' {aka 'void (*)(struct _GucharmapChartableAccessibleClass *)'} to 'void (*)(void *, void *)' [-Wcast-function-type]
  733 |         (GClassInitFunc) gucharmap_chartable_accessible_class_init, /* class init */
      |         ^
gucharmap-chartable-accessible.c:738:9: warning: cast between incompatible function types from 'void (*)(GucharmapChartableAccessible *)' {aka 'void (*)(struct _GucharmapChartableAccessible *)'} to 'void (*)(GTypeInstance *, void *)' {aka 'void (*)(struct _GTypeInstance *, void *)'} [-Wcast-function-type]
  738 |         (GInstanceInitFunc) gucharmap_chartable_accessible_init, /* instance init */
      |         ^
gucharmap-chartable-accessible.c:743:11: warning: cast between incompatible function types from 'void (*)(AtkTableIface *)' {aka 'void (*)(struct _AtkTableIface *)'} to 'void (*)(void *, void *)' [-Wcast-function-type]
  743 |           (GInterfaceInitFunc) gucharmap_chartable_accessible_table_interface_init,
      |           ^
gucharmap-chartable-accessible.c:749:11: warning: cast between incompatible function types from 'void (*)(AtkComponentIface *)' {aka 'void (*)(struct _AtkComponentIface *)'} to 'void (*)(void *, void *)' [-Wcast-function-type]
  749 |           (GInterfaceInitFunc) gucharmap_chartable_accessible_component_interface_init,
      |           ^
  CC       libgucharmap_2_90_la-gucharmap-chartable-cell-accessible.lo
setting SOURCE_DATE_EPOCH to timestamp 1582046554 of file VirtualBox-6.1.4/tools/win.x86/exports/nt4/version.dll.exports
patching sources
++++ sed -e 's@MKISOFS --version@MKISOFS -version@' -e 's@PYTHONDIR=.*@PYTHONDIR=@' -e 's@CXX_FLAGS="\(.*\)"@CXX_FLAGS="-std=c++11 \1"@' -e 's@TOOLQT5BIN=.*@TOOLQT5BIN="/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/bin"@' -i configure
++++ xargs -n 1 patchelf --set-interpreter /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/ld-linux.so.2
++++ ls kBuild/bin/linux.x86/kDepIDB kBuild/bin/linux.x86/kDepObj kBuild/bin/linux.x86/kDepPre kBuild/bin/linux.x86/kObjCache kBuild/bin/linux.x86/kmk kBuild/bin/linux.x86/kmk_append kBuild/bin/linux.x86/kmk_ash kBuild/bin/linux.x86/kmk_cat kBuild/bin/linux.x86/kmk_chmod kBuild/bin/linux.x86/kmk_cmp kBuild/bin/linux.x86/kmk_cp kBuild/bin/linux.x86/kmk_echo kBuild/bin/linux.x86/kmk_expr kBuild/bin/linux.x86/kmk_fgmake kBuild/bin/linux.x86/kmk_gmake kBuild/bin/linux.x86/kmk_install kBuild/bin/linux.x86/kmk_ln kBuild/bin/linux.x86/kmk_md5sum kBuild/bin/linux.x86/kmk_mkdir kBuild/bin/linux.x86/kmk_mv kBuild/bin/linux.x86/kmk_printf kBuild/bin/linux.x86/kmk_redirect kBuild/bin/linux.x86/kmk_rm kBuild/bin/linux.x86/kmk_rmdir kBuild/bin/linux.x86/kmk_sed kBuild/bin/linux.x86/kmk_sleep kBuild/bin/linux.x86/kmk_test kBuild/bin/linux.x86/kmk_time kBuild/bin/linux.x86/kmk_touch tools/linux.x86/bin/yasm
++++ xargs -n 1 patchelf --set-interpreter /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/ld-linux-x86-64.so.2
++++ ls kBuild/bin/linux.amd64/kDepIDB kBuild/bin/linux.amd64/kDepObj kBuild/bin/linux.amd64/kDepPre kBuild/bin/linux.amd64/kObjCache kBuild/bin/linux.amd64/kmk kBuild/bin/linux.amd64/kmk_append kBuild/bin/linux.amd64/kmk_ash kBuild/bin/linux.amd64/kmk_cat kBuild/bin/linux.amd64/kmk_chmod kBuild/bin/linux.amd64/kmk_cmp kBuild/bin/linux.amd64/kmk_cp kBuild/bin/linux.amd64/kmk_echo kBuild/bin/linux.amd64/kmk_expr kBuild/bin/linux.amd64/kmk_fgmake kBuild/bin/linux.amd64/kmk_gmake kBuild/bin/linux.amd64/kmk_install kBuild/bin/linux.amd64/kmk_ln kBuild/bin/linux.amd64/kmk_md5sum kBuild/bin/linux.amd64/kmk_mkdir kBuild/bin/linux.amd64/kmk_mv kBuild/bin/linux.amd64/kmk_printf kBuild/bin/linux.amd64/kmk_redirect kBuild/bin/linux.amd64/kmk_rm kBuild/bin/linux.amd64/kmk_rmdir kBuild/bin/linux.amd64/kmk_sed kBuild/bin/linux.amd64/kmk_sleep kBuild/bin/linux.amd64/kmk_test kBuild/bin/linux.amd64/kmk_time kBuild/bin/linux.amd64/kmk_touch tools/linux.amd64/bin/yasm
  CC       libgucharmap_2_90_la-gucharmap-chartable.lo
++++ grep 'libpulse\.so\.0' src include -rI --files-with-match
++++ xargs sed -i -e '
  s@"libpulse\.so\.0"@"/nix/store/aj9lf3nz1flz357fxr59dh3pj9qaq68g-libpulseaudio-13.0/lib/libpulse.so.0"@g'
gucharmap-chartable.c: In function 'get_cell_at_xy':
gucharmap-chartable.c:860:12: warning: comparison of integer expressions of different signedness: 'guint' {aka 'unsigned int'} and 'int' [-Wsign-compare]
  860 |   if (cell > priv->last_cell)
      |            ^
gucharmap-chartable.c: In function 'set_active_char':
gucharmap-chartable.c:1117:12: warning: comparison of integer expressions of different signedness: 'guint' {aka 'unsigned int'} and 'int' [-Wsign-compare]
 1117 |   if (cell == -1) {
      |            ^~
gucharmap-chartable.c: In function 'gucharmap_chartable_drag_data_received':
gucharmap-chartable.c:1291:74: warning: comparison of integer expressions of different signedness: 'gint' {aka 'int'} and 'unsigned int' [-Wsign-compare]
 1291 |   else if (gucharmap_codepoint_list_get_index (priv->codepoint_list, wc) == (guint)(-1))
      |                                                                          ^~
++++ grep 'libdbus-1\.so\.3' src include -rI --files-with-match
++++ xargs sed -i -e '
  s@"libdbus-1\.so\.3"@"/nix/store/qvcw4i3i4v2jv6dfzl1xlr3a1yxb5iy2-dbus-1.12.16-lib/lib/libdbus-1.so.3"@g'
  CC       libgucharmap_2_90_la-gucharmap-codepoint-list.lo
  CC       libgucharmap_2_90_la-gucharmap-init.lo
++++ xargs sed -i -e '
  s@"libasound\.so\.2"@"/nix/store/39irl8qrw76ccjvwvz8bdrmbvfqgdrcs-alsa-lib-1.1.9/lib/libasound.so.2"@g'
++++ grep 'libasound\.so\.2' src include -rI --files-with-match
  CC       libgucharmap_2_90_la-gucharmap-script-chapters-model.lo
  CC       libgucharmap_2_90_la-gucharmap-script-codepoint-list.lo
++++ export USER=nix
++++ USER=nix
++++ set +x
applying patch /nix/store/1q258qxlxf7g19h7bzsa4kp5dxsp361b-hardened.patch
patching file include/iprt/mangling.h
Hunk #1 succeeded at 1683 (offset 243 lines).
Hunk #2 succeeded at 1722 (offset 243 lines).
patching file include/iprt/path.h
Hunk #1 succeeded at 1183 (offset 119 lines).
patching file include/iprt/process.h
Hunk #1 succeeded at 343 (offset 16 lines).
patching file src/VBox/HostDrivers/Support/SUPR3HardenedVerify.cpp
Hunk #1 succeeded at 1531 (offset 29 lines).
patching file src/VBox/Main/src-server/generic/NetIf-generic.cpp
patching file src/VBox/Runtime/r3/path.cpp
patching file src/VBox/Runtime/r3/process.cpp
patching file src/VBox/Main/src-server/NetworkServiceRunner.cpp
patching file src/VBox/Main/src-all/MachineLaunchVMCommonWorker.cpp
applying patch /nix/store/1nghw7fd8zn2hqszy17cvb4w9gr796r7-extra_symbols.patch
patching file src/VBox/HostDrivers/linux/Makefile
applying patch /nix/store/w8n9qqgadc6gd3rydzgkzhixkpxpjbza-qt-env-vars.patch
patching file src/VBox/HostDrivers/Support/SUPR3HardenedMain.cpp
Hunk #1 succeeded at 2192 (offset 61 lines).
applying patch /nix/store/c7i63bbc06cc1yjx0m7h20qkiwm55y42-qtx11extras.patch
patching file kBuild/units/qt5.kmk
configuring
Checking for environment: Determined build machine: linux.amd64, target machine: linux.amd64, OK.
Checking for kBuild: found, OK.
Checking for gcc: found version 9.2.0, OK.
Checking for Open Watcom:
  ** Open Watcom was not found, using alternative BIOS sources!
Checking for iasl: found version 20190108, OK.
Checking for xslt: found, OK.
Checking for pthread: found, OK.
gucharmap-script-codepoint-list.c: In function 'get_chars_for_script':
gucharmap-script-codepoint-list.c:92:22: warning: comparison of integer expressions of different signedness: 'gint' {aka 'int'} and 'long unsigned int' [-Wsign-compare]
   92 |       for (i = 0;  i < G_N_ELEMENTS (unicode_scripts);  i++)
      |                      ^
gucharmap-script-codepoint-list.c:94:33: warning: comparison of integer expressions of different signedness: 'gunichar' {aka 'const unsigned int'} and 'int' [-Wsign-compare]
   94 |    if (unicode_scripts[i].start > prev_end + 1)
      |                                 ^
gucharmap-script-codepoint-list.c:102:18: warning: comparison of integer expressions of different signedness: 'gint' {aka 'int'} and 'long unsigned int' [-Wsign-compare]
  102 |   for (i = 0;  i < G_N_ELEMENTS (unicode_scripts);  i++)
      |                  ^
gucharmap-script-codepoint-list.c:111:18: warning: comparison of integer expressions of different signedness: 'gint' {aka 'int'} and 'long unsigned int' [-Wsign-compare]
  111 |   for (i = 0;  i < G_N_ELEMENTS (unicode_scripts);  i++)
      |                  ^
gucharmap-script-codepoint-list.c:115:33: warning: comparison of integer expressions of different signedness: 'gunichar' {aka 'const unsigned int'} and 'int' [-Wsign-compare]
  115 |    if (unicode_scripts[i].start > prev_end + 1)
      |                                 ^
gucharmap-script-codepoint-list.c: In function 'get_char':
gucharmap-script-codepoint-list.c:190:17: warning: comparison of integer expressions of different signedness: 'gint' {aka 'int'} and 'gunichar' {aka 'unsigned int'} [-Wsign-compare]
  190 |       if (index > range->index + range->end - range->start)
      |                 ^
gucharmap-script-codepoint-list.c: In function 'get_index':
gucharmap-script-codepoint-list.c:212:18: warning: comparison of integer expressions of different signedness: 'gint' {aka 'int'} and 'guint' {aka 'unsigned int'} [-Wsign-compare]
  212 |   for (i = 0;  i < priv->ranges->len;  i++)
      |                  ^
Checking for libxml2: found version 2.9.10, OK.
Checking for libIDL: found version 0.8.14, OK.
  CC       libgucharmap_2_90_la-gucharmap-unicode-info.lo
Checking for ssl: found version OpenSSL 1.1.1d  10 Sep 2019, OK.
Checking for libcurl: found version 7.68.0, OK.
In file included from gucharmap-unicode-info.c:33:
unicode-versions.h:187:21: error: 'GUCHARMAP_UNICODE_VERSION_13_0' undeclared here (not in a function); did you mean 'GUCHARMAP_UNICODE_VERSION_12_0'?
  187 |   { 0x08BE, 0x08C7, GUCHARMAP_UNICODE_VERSION_13_0 },
      |                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                     GUCHARMAP_UNICODE_VERSION_12_0
Checking for libvpx: found version 1.7.0, OK.
Checking for libopus: found, OK.
make[3]: *** [Makefile:981: libgucharmap_2_90_la-gucharmap-unicode-info.lo] Error 1
make[3]: Leaving directory '/build/source/gucharmap'
make[2]: *** [Makefile:697: all] Error 2
make[2]: Leaving directory '/build/source/gucharmap'
make[1]: *** [Makefile:614: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:496: all] Error 2
builder for '/nix/store/2fcf6x1asv7nd2rxfx3z9x4dgxacijgx-gucharmap-12.0.1.drv' failed with exit code 2
cannot build derivation '/nix/store/synw2sc82pw45vnn173knnyl5rwqsry6-mate-applets-1.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ffc78pab7lb88cxym79agzshirz5kmgz-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a6wyl43wcfi3q3qd1wk8yd1zdc3ng5mk-xsession.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b3wn5qxhsrjbrd5hahlcha7yqadlh0yw-xsession.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cqgl4n9vgmpgji5fpvcaiqb42y6cppff-xsession.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lmb917a5gi05pwk3vi0ppkx280r4dhrm-xsession.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p1y3h7256xvj7hf7vpcgzzjkyqaaw5p0-xsession.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sgg92ydyxyivgj1c2vmw0lpdx3qaq7bf-xsession.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ha09qp2in6zap91vsg8i69gchrnvlafy-nixos-system-bx26-20.09pre217537.d96bd3394b7.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ha09qp2in6zap91vsg8i69gchrnvlafy-nixos-system-bx26-20.09pre217537.d96bd3394b7.drv' failed

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83767
