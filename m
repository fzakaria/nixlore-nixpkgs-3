From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build with qemu package from nixpkgs 17.09
Date: Tue, 26 Dec 2017 00:21:14 +0000
Message-ID: <33061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33061
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
[100] root@nixos_root_server> nixos-rebuild dry-activate                                                                                                                                                                                                                     ~
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/fabbclb2jmvn8jdhrgjxb2lp00i0cm89-libpulseaudio-10.0.drv
  /nix/store/zgvcfzr2p6gqrlf3wps71dm429g008lg-SDL-1.2.15.drv
  /nix/store/ikz5bncsgfrjvf8p1y1m23cwh8j8l36g-qemu-2.9.1.drv
  /nix/store/kn1kwx0rhm2pa2clsd40r7b37jy1kb0a-system-path.drv
  /nix/store/2k8787dj9dsg1czhqy1rin6cmylb6zch-unit-polkit.service.drv
  /nix/store/9gi311nhi8fz8anvxfm8k7pk96w33h8j-dbus-1.drv
  /nix/store/b45cp8ws2zxfmjaqrscg35lvfs16svry-unit-dbus.service.drv
  /nix/store/fxrn2857dy6ns5rdr9xj7fwaqh2c6jqs-unit-systemd-fsck-.service.drv
  /nix/store/7h5yd8vgkdnwxglkp1xg8b08mq1m97wz-system-units.drv
  /nix/store/m126wmgly7h1m2gakv7aqxwbxxi0paif-user-units.drv
  /nix/store/xqvxmhqr46xmnwy9vil4lg4a9038x2a1-etc.drv
  /nix/store/s1l9k6yhy78i73mqr44hqvb6jpghb52c-nixos-system-nixos_root_server-17.09.2476.53e6d671a96.drv
these paths will be fetched (1.22 MiB download, 4.94 MiB unpacked):
  /nix/store/bvaxz45q89d98lrmymdld5nx0l58dh77-spice-0.13.3
  /nix/store/dwy00gw28j3hmcp3lilnnhjg6k78zb3a-celt-0.5.1.3
  /nix/store/id9d6d9d6xzq51q5if7dlfgbxyh5l4dl-libkrb5-1.15.2
  /nix/store/y1hafpkml1fc9cibyimvk3ml0dps70yf-cyrus-sasl-2.1.26
fetching path ‘/nix/store/dwy00gw28j3hmcp3lilnnhjg6k78zb3a-celt-0.5.1.3’...
building path(s) ‘/nix/store/9bq6zsywxy2dsh46gqj59q2wlrniiykv-libpulseaudio-10.0’, ‘/nix/store/k92vkkn9a54xx7hghxilwbnxllpsa6ar-libpulseaudio-10.0-dev’
fetching path ‘/nix/store/id9d6d9d6xzq51q5if7dlfgbxyh5l4dl-libkrb5-1.15.2’...

*** Downloading ‘https://cache.nixos.org/nar/1nwpf8p12qww0xc4fqapjps539a47arybkzk8lhgbis0hxwhi81k.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/dwy00gw28j3hmcp3lilnnhjg6k78zb3a-celt-0.5.1.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/022966s6gyi6970g2ibhd2b8xddvxdv2x7r0m7clg5wdpxpnyz99.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/id9d6d9d6xzq51q5if7dlfgbxyh5l4dl-libkrb5-1.15.2’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 48684  100 48684    0     0  48684      0  0:00:01 --:--:--  0:00:01  565k

unpacking sources
unpacking source archive /nix/store/km2csq05ny3aqpkrmgz2q5s1wkmxb798-pulseaudio-10.0.tar.xz
100  711k  100  711k    0     0   711k      0  0:00:01 --:--:--  0:00:01 5310k

fetching path ‘/nix/store/y1hafpkml1fc9cibyimvk3ml0dps70yf-cyrus-sasl-2.1.26’...

*** Downloading ‘https://cache.nixos.org/nar/05ffzmfbvkah0815w36zaq12zvxcaf2gbxji4d6qlx3p55wpr885.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/y1hafpkml1fc9cibyimvk3ml0dps70yf-cyrus-sasl-2.1.26’...
source root is pulseaudio-10.0
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0setting SOURCE_DATE_EPOCH to timestamp 1484711815 of file pulseaudio-10.0/man/start-pulseaudio-x11.1
patching sources
applying patch /nix/store/vzn7rzqr2f4wkcjyssyb1lx0cqp6z1s5-caps-fix.patch
patching file configure.ac
Hunk #1 succeeded at 650 (offset 30 lines).
autoreconfPhase
100  126k  100  126k    0     0   126k      0  0:00:01 --:--:--  0:00:01 1394k

fetching path ‘/nix/store/bvaxz45q89d98lrmymdld5nx0l58dh77-spice-0.13.3’...

*** Downloading ‘https://cache.nixos.org/nar/1x5sl7s6qy7d3hzap4mjimi1pkhmx5zszbcpid93z5ppqfm24r3d.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/bvaxz45q89d98lrmymdld5nx0l58dh77-spice-0.13.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0autoreconf: Entering directory `.'
autoreconf: running: autopoint --force
100  359k  100  359k    0     0   359k      0  0:00:01 --:--:--  0:00:01 3240k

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
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
configure.ac:89: warning: AC_COMPILE_IFELSE was called before AC_USE_SYSTEM_EXTENSIONS
../../lib/autoconf/specific.m4:368: AC_USE_SYSTEM_EXTENSIONS is expanded from...
configure.ac:89: the top level
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
configure.ac:89: warning: AC_COMPILE_IFELSE was called before AC_USE_SYSTEM_EXTENSIONS
../../lib/autoconf/specific.m4:368: AC_USE_SYSTEM_EXTENSIONS is expanded from...
configure.ac:89: the top level
autoreconf: configure.ac: tracing
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
configure.ac:89: warning: AC_COMPILE_IFELSE was called before AC_USE_SYSTEM_EXTENSIONS
../../lib/autoconf/specific.m4:368: AC_USE_SYSTEM_EXTENSIONS is expanded from...
configure.ac:89: the top level
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'build-aux'.
libtoolize: copying file 'build-aux/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
configure.ac:89: warning: AC_COMPILE_IFELSE was called before AC_USE_SYSTEM_EXTENSIONS
../../lib/autoconf/specific.m4:368: AC_USE_SYSTEM_EXTENSIONS is expanded from...
configure.ac:89: the top level
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
configure.ac:89: warning: AC_COMPILE_IFELSE was called before AC_USE_SYSTEM_EXTENSIONS
../../lib/autoconf/specific.m4:368: AC_USE_SYSTEM_EXTENSIONS is expanded from...
configure.ac:89: the top level
autoreconf: running: /nix/store/wmpq2w0c175ggmn0fyyrs58krl285c3i-autoconf-2.69/bin/autoconf --force
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
configure.ac:89: warning: AC_COMPILE_IFELSE was called before AC_USE_SYSTEM_EXTENSIONS
../../lib/autoconf/specific.m4:368: AC_USE_SYSTEM_EXTENSIONS is expanded from...
configure.ac:89: the top level
autoreconf: running: /nix/store/wmpq2w0c175ggmn0fyyrs58krl285c3i-autoconf-2.69/bin/autoheader --force
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
configure.ac:89: warning: AC_COMPILE_IFELSE was called before AC_USE_SYSTEM_EXTENSIONS
../../lib/autoconf/specific.m4:368: AC_USE_SYSTEM_EXTENSIONS is expanded from...
configure.ac:89: the top level
autoreconf: running: automake --add-missing --copy --force-missing
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
sh: ./git-version-gen: Permission denied
configure.ac:89: warning: AC_COMPILE_IFELSE was called before AC_USE_SYSTEM_EXTENSIONS
../../lib/autoconf/specific.m4:368: AC_USE_SYSTEM_EXTENSIONS is expanded from...
configure.ac:89: the top level
configure.ac:106: warning: The 'AM_PROG_MKDIR_P' macro is deprecated, and its use is discouraged.
configure.ac:106: You should use the Autoconf-provided 'AC_PROG_MKDIR_P' macro instead,
configure.ac:106: and use '$(MKDIR_P)' instead of '$(mkdir_p)'in your Makefile.am files.
configure.ac:82: installing 'build-aux/compile'
configure.ac:29: installing 'build-aux/missing'
src/Makefile.am: installing 'build-aux/depcomp'
autoreconf: Leaving directory `.'
configuring
patching script interpreter paths in bootstrap.sh
bootstrap.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hqi64wjn83nw4mnf9a5z9r4vmpl72j3r-bash-4.4-p12/bin/bash"
/nix/store/066fqdvgfnzdr27i1ffz7cghf8r89glg-stdenv/setup: line 98: ./bootstrap.sh: Permission denied
builder for ‘/nix/store/fabbclb2jmvn8jdhrgjxb2lp00i0cm89-libpulseaudio-10.0.drv’ failed with exit code 126
cannot build derivation ‘/nix/store/zgvcfzr2p6gqrlf3wps71dm429g008lg-SDL-1.2.15.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ikz5bncsgfrjvf8p1y1m23cwh8j8l36g-qemu-2.9.1.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/kn1kwx0rhm2pa2clsd40r7b37jy1kb0a-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/9gi311nhi8fz8anvxfm8k7pk96w33h8j-dbus-1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2k8787dj9dsg1czhqy1rin6cmylb6zch-unit-polkit.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/fxrn2857dy6ns5rdr9xj7fwaqh2c6jqs-unit-systemd-fsck-.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/b45cp8ws2zxfmjaqrscg35lvfs16svry-unit-dbus.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/7h5yd8vgkdnwxglkp1xg8b08mq1m97wz-system-units.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/m126wmgly7h1m2gakv7aqxwbxxi0paif-user-units.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/xqvxmhqr46xmnwy9vil4lg4a9038x2a1-etc.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/s1l9k6yhy78i73mqr44hqvb6jpghb52c-nixos-system-nixos_root_server-17.09.2476.53e6d671a96.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/s1l9k6yhy78i73mqr44hqvb6jpghb52c-nixos-system-nixos_root_server-17.09.2476.53e6d671a96.drv’ failed
```
Why this shit can't just working????

### Steps to reproduce
environment.systemPackages = with pkgs; [
  qemu
];


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.71, NixOS, 17.09.2476.53e6d671a96 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2476.53e6d671a96"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33061
