From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: subversion-1.9.5 build failure against libressl (serf error)
Date: Tue, 21 Feb 2017 20:54:18 +0000
Message-ID: <23056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23056
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I have `libressl` enabled via either of the two:
```
nixpkgs.config = {
    ...
    packageOverrides = pkgs: rec {
        ...
#       openssl = pkgs.libressl_2_4;    # override the default openssl implementation with libressl.
        openssl = pkgs.libressl;
        ...
    };
    ...
};
```
`subversion` strangely fails to build, with a `serf` error:
```
# nixos-rebuild build
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/zwwga54h37a6myl41pncnznqpc19a2bd-subversion-1.9.5.drv
  /nix/store/gf5hpasj06gj33684ak1qvxwrnjy5fqv-nix-prefetch-svn.drv
  /nix/store/nqfyyyjbjg61s1hqk2d0vgbvb8gh2pbf-nix-prefetch-scripts.drv
  /nix/store/nakv52pl2j9x84klismvcs90hr8kmspb-system-path.drv
  /nix/store/2033irq2gkclhw72y561a6vbbjb30a9g-unit-polkit.service.drv
  /nix/store/df7symb91ijwc0j5aa2d2lbkjbhn4wra-dbus-1.drv
  /nix/store/gfwxfvih90h840i342kni5k7glym22fs-unit-dbus.service.drv
  /nix/store/lib1pfkkf7gh2y3jyvqsm4xqg87y46dd-system-units.drv
  /nix/store/ynn3n3ssd1cqq3w4ksgs12lrsx9rmy4s-user-units.drv
  /nix/store/d0x1l1bwgc7njnbn51y5f6xgglqnxqji-etc.drv
  /nix/store/dxw34dkcrrd51s87j3b9428lr06453p9-nixos-system-braid-17.03.git.82e0412.drv
building path(s) ‘/nix/store/cvwqz7y9p3ijz0p6i0bnab2z6s30dynl-subversion-1.9.5-dev’, ‘/nix/store/hawgvafmvybp5khaz6ly0m9vyrn7x577-subversion-1.9.5’, ‘/nix/store/xrqrpkqc6l4p9f3fz59gw35lgnmfr0n2-subversion-1.9.5-man’
unpacking sources
unpacking source archive /nix/store/4d8fxqapxw09qk3famb5vw5m396528ra-subversion-1.9.5.tar.bz2
source root is subversion-1.9.5
setting SOURCE_DATE_EPOCH to timestamp 1479736676 of file subversion-1.9.5/subversion/tests/libsvn_wc/wc-test-queries.h
patching sources
applying patch /nix/store/y2pxmsc6py9zpqzikz4zr061rbphs478-apr-1.patch
patching file subversion/bindings/swig/perl/native/Makefile.PL.in
configuring
fixing libtool script ./build/ltmain.sh
configure flags: --disable-static --prefix=/nix/store/hawgvafmvybp5khaz6ly0m9vyrn7x577-subversion-1.9.5         --bindir=/nix/store/hawgvafmvybp5khaz6ly0m9vyrn7x577-subversion-1.9.5/bin --sbindir=/nix/store/hawgvafmvybp5khaz6ly0m9vyrn7x577-subversion-1.9.5/sbin         --includedir=/nix/store/cvwqz7y9p3ijz0p6i0bnab2z6s30dynl-subversion-1.9.5-dev/include --oldincludedir=/nix/store/cvwqz7y9p3ijz0p6i0bnab2z6s30dynl-subversion-1.9.5-dev/include         --mandir=/nix/store/xrqrpkqc6l4p9f3fz59gw35lgnmfr0n2-subversion-1.9.5-man/share/man --infodir=/nix/store/xrqrpkqc6l4p9f3fz59gw35lgnmfr0n2-subversion-1.9.5-man/share/info         --docdir=/nix/store/hawgvafmvybp5khaz6ly0m9vyrn7x577-subversion-1.9.5/share/doc/subversion         --libdir=/nix/store/hawgvafmvybp5khaz6ly0m9vyrn7x577-subversion-1.9.5/lib --libexecdir=/nix/store/hawgvafmvybp5khaz6ly0m9vyrn7x577-subversion-1.9.5/libexec         --localedir=/nix/store/hawgvafmvybp5khaz6ly0m9vyrn7x577-subversion-1.9.5/share/locale         --with-berkeley-db
--without-apxs
--without-swig

--disable-keychain
--without-sasl
--with-serf=/nix/store/276zmgjbc7rsi75l9x0xlj33bkbj3z8v-serf-1.3.9
--with-zlib=/nix/store/arlnb1fiywskba1xrdf8n4rmnqadkv1x-zlib-1.2.11-dev
--with-sqlite=/nix/store/rv48l1isv40pqn690agxww13a01aqj2m-sqlite-3.16.2-dev
 
configure: Configuring Subversion 1.9.5
configure: creating config.nice
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking if gcc accepts -std=c90... yes
checking if gcc accepts -w... yes
checking if gcc accepts -Werror=unknown-warning-option... no
checking whether we are using the GNU C++ compiler... yes
checking whether g++ accepts -g... yes
checking if g++ accepts -std=c++98... yes
checking if g++ accepts -w... yes
checking if g++ accepts -Werror=unknown-warning-option... no
checking how to run the C preprocessor... gcc -E
checking for a sed that does not truncate output... /nix/store/ja24yymx0lfhi3x2m44sam9a50dngr4x-gnused-4.4/bin/sed
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking target system type... x86_64-unknown-linux-gnu
checking for grep that handles long lines and -e... /nix/store/h1avha3yg0z9y4pb2q317hjmyy1gq3hi-gnugrep-3.0/bin/grep
checking for egrep... /nix/store/h1avha3yg0z9y4pb2q317hjmyy1gq3hi-gnugrep-3.0/bin/grep -E
checking whether ln -s works... yes
checking for a BSD-compatible install... /nix/store/zy2g06kpg8d5byd8yss1c227gf2wm3cf-coreutils-8.26/bin/install -c
configure: Apache Portable Runtime (APR) library configuration
checking for APR... yes
checking APR version... 1.5.2
configure: Apache Portable Runtime Utility (APRUTIL) library configuration
checking for APR-util... yes
checking APRUTIL version... 1.5.4
checking for pkg-config... no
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
configure: serf library configuration via pkg-config
configure: serf library configuration via prefix
checking serf.h usability... yes
checking serf.h presence... yes
checking for serf.h... yes
checking for serf_context_create in -lserf-1... no
checking was serf enabled... no

An appropriate version of serf could not be found, so libsvn_ra_serf
will not be built.  If you want to build libsvn_ra_serf, please
install serf 1.3.4 or newer.

configure: error: Serf was explicitly enabled but an appropriate version was not found.
builder for ‘/nix/store/zwwga54h37a6myl41pncnznqpc19a2bd-subversion-1.9.5.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/gf5hpasj06gj33684ak1qvxwrnjy5fqv-nix-prefetch-svn.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/nqfyyyjbjg61s1hqk2d0vgbvb8gh2pbf-nix-prefetch-scripts.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/nakv52pl2j9x84klismvcs90hr8kmspb-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/df7symb91ijwc0j5aa2d2lbkjbhn4wra-dbus-1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2033irq2gkclhw72y561a6vbbjb30a9g-unit-polkit.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/gfwxfvih90h840i342kni5k7glym22fs-unit-dbus.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/lib1pfkkf7gh2y3jyvqsm4xqg87y46dd-system-units.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/ynn3n3ssd1cqq3w4ksgs12lrsx9rmy4s-user-units.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/d0x1l1bwgc7njnbn51y5f6xgglqnxqji-etc.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/dxw34dkcrrd51s87j3b9428lr06453p9-nixos-system-braid-17.03.git.82e0412.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/dxw34dkcrrd51s87j3b9428lr06453p9-nixos-system-braid-17.03.git.82e0412.drv’ failed
```
Any ideas? This builds fine if I take the `libressl` override away.

FWIW, I'd never had a problem with subversion like this until a few days ago (I am following `nixpkgs` master and update quite often). I had a quick look through the recent commits but nothing stood out to me, other than that `serf` was updated 19 days ago with commit 5063a80...

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
`17.03.git.4c76837 (Gorilla)`

* Nix version: (run `nix-env --version`)
`nix-env (Nix) 1.11.6`

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
`"17.03.git.4c76837bc7"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23056
