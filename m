From: "jameshfisher" <jameshfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing gnome-terminal fails; could not find gtk-builder-convert
Date: Sun, 09 Feb 2014 13:52:21 +0000
Message-ID: <1718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1718
X-GitHub-Login: jameshfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying out NixOS and ran across this error when installing `gnome-terminal` using `nix-env -i gnome-terminal`. Here's what happens.

```
installing `gnome-terminal-3.4.1.1'
download-using-manifests.pl: perl: warning: Setting locale failed.
download-using-manifests.pl: perl: warning: Please check that your locale settings:
download-using-manifests.pl:    LANGUAGE = (unset),
download-using-manifests.pl:    LC_ALL = (unset),
download-using-manifests.pl:    LANG = "en_UK.UTF-8"
download-using-manifests.pl:     are supported and installed on your system.
download-using-manifests.pl: perl: warning: Falling back to the standard locale ("C").
download-from-binary-cache.pl: perl: warning: Setting locale failed.
download-from-binary-cache.pl: perl: warning: Please check that your locale settings:
download-from-binary-cache.pl:  LANGUAGE = (unset),
download-from-binary-cache.pl:  LC_ALL = (unset),
download-from-binary-cache.pl:  LANG = "en_UK.UTF-8"
download-from-binary-cache.pl:     are supported and installed on your system.
download-from-binary-cache.pl: perl: warning: Falling back to the standard locale ("C").
these derivations will be built:
  /nix/store/qqssl81qczkxs03qk05vd1z4n3566r6w-gnome-terminal-3.4.1.1.drv
building path(s) `/nix/store/y50nm469n9h6wpv49cdil07yxhi4s0jq-gnome-terminal-3.4.1.1'
[pbuilding /nix/store/y50nm469n9h6wpv49cdil07yxhi4s0jq-gnome-terminal-3.4.1.1
[punpacking sources
[3punpacking source archive /nix/store/2hh0s7a2v2ha4k1vq1vc40hmv98axdai-gnome-terminal-3.4.1.1.tar.xz
[qsource root is gnome-terminal-3.4.1.1
[q[ppatching sources
[q[pconfiguring
fixing libtool script ./ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/y50nm469n9h6wpv49cdil07yxhi4s0jq-gnome-terminal-3.4.1.1 --disable-scrollkeeper 
checking for a BSD-compatible install... /nix/store/dz9pvnjmvnhikfwyf624zzkj3cv7mbqi-coreutils-8.21/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/dz9pvnjmvnhikfwyf624zzkj3cv7mbqi-coreutils-8.21/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking for style of include used by make... GNU
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking dependency style of gcc... none
checking how to run the C preprocessor... gcc -E
checking for grep that handles long lines and -e... /nix/store/fqkg6ksbfif6fp5749gh4d3falq18mi8-gnugrep-2.14/bin/grep
checking for egrep... /nix/store/fqkg6ksbfif6fp5749gh4d3falq18mi8-gnugrep-2.14/bin/grep -E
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
checking whether byte ordering is bigendian... no
checking whether to disable maintainer-specific portions of Makefiles... yes
checking for pkg-config... /nix/store/2dzzk7qs89bhl1lz0ywbhphd2ys96l10-pkg-config-0.23/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking for gcc... (cached) gcc
checking whether we are using the GNU C compiler... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to accept ISO C89... (cached) none needed
checking dependency style of gcc... (cached) none
checking for library containing strerror... none required
checking for ANSI C header files... (cached) yes
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/2f7xdpdsv0m7777xi6mcin0rsshxlwm0-gnused-4.2.1/bin/sed
checking for fgrep... /nix/store/fqkg6ksbfif6fp5749gh4d3falq18mi8-gnugrep-2.14/bin/grep -F
checking for ld used by gcc... /nix/store/imgyva7wqc81w91q1agfrqk77b827hqv-gcc-wrapper-4.6.3/bin/ld
checking if the linker (/nix/store/imgyva7wqc81w91q1agfrqk77b827hqv-gcc-wrapper-4.6.3/bin/ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... /nix/store/46595bx2k3yjznihv898592qnzirbvgm-binutils-2.23.1/bin/nm -B
checking the name lister (/nix/store/46595bx2k3yjznihv898592qnzirbvgm-binutils-2.23.1/bin/nm -B) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking whether the shell understands some XSI constructs... yes
checking whether the shell understands "+="... yes
checking how to convert x86_64-unknown-linux-gnu file names to x86_64-unknown-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-unknown-linux-gnu file names to toolchain format... func_convert_file_noop
checking for /nix/store/imgyva7wqc81w91q1agfrqk77b827hqv-gcc-wrapper-4.6.3/bin/ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for ar... ar
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse /nix/store/46595bx2k3yjznihv898592qnzirbvgm-binutils-2.23.1/bin/nm -B output from gcc object... ok
checking for sysroot... no
./configure: line 7713: /usr/bin/file: No such file or directory
checking for mt... no
checking if : is a manifest tool... no
checking for dlfcn.h... yes
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... yes
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (/nix/store/imgyva7wqc81w91q1agfrqk77b827hqv-gcc-wrapper-4.6.3/bin/ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking whether NLS is requested... yes
checking for intltool >= 0.40.0... 0.50.2 found
checking for intltool-update... /nix/store/xkqr194svv4225bf4ky2qp3xssyhm6mh-intltool-0.50.2/bin/intltool-update
checking for intltool-merge... /nix/store/xkqr194svv4225bf4ky2qp3xssyhm6mh-intltool-0.50.2/bin/intltool-merge
checking for intltool-extract... /nix/store/xkqr194svv4225bf4ky2qp3xssyhm6mh-intltool-0.50.2/bin/intltool-extract
checking for xgettext... /nix/store/ksnsflf4h11gbq0h221bs288ndladi7y-gettext-0.18.1.1/bin/xgettext
checking for msgmerge... /nix/store/ksnsflf4h11gbq0h221bs288ndladi7y-gettext-0.18.1.1/bin/msgmerge
checking for msgfmt... /nix/store/ksnsflf4h11gbq0h221bs288ndladi7y-gettext-0.18.1.1/bin/msgfmt
checking for gmsgfmt... /nix/store/ksnsflf4h11gbq0h221bs288ndladi7y-gettext-0.18.1.1/bin/msgfmt
checking for perl... /nix/store/psyc426j0w4plpphgsrir7k96iaccdyw-perl-5.16.3/bin/perl
checking for perl >= 5.8.1... 5.16.3
checking for XML::Parser... ok
checking locale.h usability... yes
checking locale.h presence... yes
checking for locale.h... yes
checking for LC_MESSAGES... yes
checking libintl.h usability... yes
checking libintl.h presence... yes
checking for libintl.h... yes
checking for ngettext in libc... yes
checking for dgettext in libc... yes
checking for bind_textdomain_codeset... yes
checking for msgfmt... (cached) /nix/store/ksnsflf4h11gbq0h221bs288ndladi7y-gettext-0.18.1.1/bin/msgfmt
checking for dcgettext... yes
checking if msgfmt accepts -c... yes
checking for gmsgfmt... (cached) /nix/store/ksnsflf4h11gbq0h221bs288ndladi7y-gettext-0.18.1.1/bin/msgfmt
checking for xgettext... (cached) /nix/store/ksnsflf4h11gbq0h221bs288ndladi7y-gettext-0.18.1.1/bin/xgettext
checking which gtk+ version to compile against... 3.0
checking for GDK target... x11
checking for TERM... yes
checking which smclient backend to use... xsmp
checking for SMCLIENT... yes
checking for gconftool-2... /nix/store/kv60c5smcx1lmxf8v7dlrxc5bvrhaa2w-gconf-3.2.5/bin/gconftool-2
Using config source xml:merged:/nix/store/kv60c5smcx1lmxf8v7dlrxc5bvrhaa2w-gconf-3.2.5/etc/gconf/gconf.xml.defaults for schema installation
Using $(sysconfdir)/gconf/schemas as install directory for schema files
checking for gtk-builder-convert... false
configure: error: gtk-builder-convert not found
[q[qbuilder for `/nix/store/qqssl81qczkxs03qk05vd1z4n3566r6w-gnome-terminal-3.4.1.1.drv' failed with exit code 1
error: build of `/nix/store/qqssl81qczkxs03qk05vd1z4n3566r6w-gnome-terminal-3.4.1.1.drv' failed
```

So it fails because `gtk-builder-convert` is missing. This file is present on my system in the store:

```
# find /nix/store/ | grep gtk-builder-convert
/nix/store/gy2k90g21yyv7w1d0s17xqnp2wxcrjy3-system-path/bin/gtk-builder-convert
/nix/store/9fnxfdpnvh32dw51mn3w63wd00xgpf1w-system-path/bin/gtk-builder-convert
/nix/store/ds058hfw7wmw1my0z4ls4z92yd1hnb15-system-path/bin/gtk-builder-convert
/nix/store/kwal7qf3pf4qsnijz77c5mxjihvibzd9-system-path/bin/gtk-builder-convert
/nix/store/3i4pb7jvskjp9w9kca9narvqmaaqphnk-system-path/bin/gtk-builder-convert
/nix/store/lv3kh1ywrdnqy6594s1il37qm2dhnc34-gtk+-2.24.22/bin/gtk-builder-convert
/nix/store/pfxwgx88s20mphh7vsjh14qls9w8j07n-system-path/bin/gtk-builder-convert
/nix/store/w8z7cy15vap5sj7yglrivzsja81c0ar1-system-path/bin/gtk-builder-convert
```

I don't know about the `system-path` module, but all of those ones are symlinks to the script in `gtk+-2.24.22`, which I suppose is supposed to be on the PATH when the installer above runs.

I don't really know where to go from here, though.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1718
