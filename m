From: "bwolf" <bwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build openssl for aarch64 on Darwin
Date: Sun, 18 Aug 2019 21:02:14 +0000
Message-ID: <66851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66851
X-GitHub-Login: bwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I Cannot build a cross environment for aarch64 on Darwin with openssl as `buildInputs`. It fails when building perl. Some patches cannot be applied.

**To Reproduce**
1. On Darwin, create a file aa64.nix, containing (see below)
2. Run `nix-shell aa64.nix` in the same directory
3. Observe that it also fails with the current HEAD as of 2019-08-18T17:00:00Z `nix-shell -I ~/Code/Play/nixpkgs aa64.nix`

Contents of `aa64.nix`:
```
with import <nixpkgs> {
  crossSystem = {
    config = "aarch64-unknown-linux-gnu";
  };
};
mkShell {
  nativeBuildInputs = with buildPackages; [ ];
  buildInputs = [ openssl_1_1 ];
}
```
**Expected behavior**
GCC (whatever version is the current default) should be built with openssl as build inputs provided.

**Additional context**
```
these derivations will be built:
  /nix/store/vjsdq95szqfw6v5y0mk8rjq4fi1l6jn4-attr-2.4.48-aarch64-unknown-linux-gnu.drv
  /nix/store/9gv8162gaaj2sys24121865fcgj873mq-acl-2.2.53-aarch64-unknown-linux-gnu.drv
  /nix/store/fik08l7nwzscddzr7qvw2642hckvh7fw-gmp-6.1.2-aarch64-unknown-linux-gnu.drv
  /nix/store/1l20bc1yjrsdamdf5gz0y80bzblyb8py-coreutils-8.31-aarch64-unknown-linux-gnu.drv
  /nix/store/xbpyz8kh72fiiyyh8iydnji9bb4cfjd9-perl-5.28.2-aarch64-unknown-linux-gnu.drv
  /nix/store/is6yzfvb6m6jjy079ngf0b44czi0jcg5-openssl-1.1.1c-aarch64-unknown-linux-gnu.drv
building '/nix/store/xbpyz8kh72fiiyyh8iydnji9bb4cfjd9-perl-5.28.2-aarch64-unknown-linux-gnu.drv'...
building '/nix/store/vjsdq95szqfw6v5y0mk8rjq4fi1l6jn4-attr-2.4.48-aarch64-unknown-linux-gnu.drv'...
building '/nix/store/fik08l7nwzscddzr7qvw2642hckvh7fw-gmp-6.1.2-aarch64-unknown-linux-gnu.drv'...
unpacking sources
unpacking source archive /nix/store/y6w1k6z7nzxhddj5dwj20clfd2q3pxb7-attr-2.4.48.tar.gz
source root is attr-2.4.48
setting SOURCE_DATE_EPOCH to timestamp 1529374653 of file attr-2.4.48/po/sv.po
patching sources
applying patch /nix/store/6afjbhgxgl3jrwiwackzslkjcn0bhd1z-?id=14adc898a36948267bfe5c63b399996879e94c98
patching file libattr/syscalls.c
unpacking sources
patching script interpreter paths in install-sh
find: 'install-sh': No such file or directory
unpacking source archive /nix/store/03qcl6mgi8zin15scvd1hszajnwz42fa-perl-5.28.2.tar.gz
patching script interpreter paths in include/install-sh
find: 'include/install-sh': No such file or directory
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.sub
unpacking sources
unpacking source archive /nix/store/8lz4k7gnsj4mj44y7vwcrhxw92m00xwp-gmp-6.1.2.tar.bz2
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.guess
configuring
fixing libtool script ./build-aux/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/2wqd9i4wsqdqbz346awmwa21pmfvz86p-attr-2.4.48-aarch64-unknown-linux-gnu --bindir=/nix/store/vbg1ccxn34amhpv026944gjgdwch93fj-attr-2.4.48-aarch64-unknown-linux-gnu-bin/bin --sbindir=/nix/store/vbg1ccxn34amhpv026944gjgdwch93fj-attr-2.4.48-aarch64-unknown-linux-gnu-bin/sbin --includedir=/nix/store/bln0gj89yacm4abx0g2yhradss505ww5-attr-2.4.48-aarch64-unknown-linux-gnu-dev/include --oldincludedir=/nix/store/bln0gj89yacm4abx0g2yhradss505ww5-attr-2.4.48-aarch64-unknown-linux-gnu-dev/include --mandir=/nix/store/dlwi3l2i4275j7afqvpn8qaxls17lppi-attr-2.4.48-aarch64-unknown-linux-gnu-man/share/man --infodir=/nix/store/vbg1ccxn34amhpv026944gjgdwch93fj-attr-2.4.48-aarch64-unknown-linux-gnu-bin/share/info --docdir=/nix/store/j8bhvfvgdv5lpbfzksihxy0w2ly66425-attr-2.4.48-aarch64-unknown-linux-gnu-doc/share/doc/attr --libdir=/nix/store/2wqd9i4wsqdqbz346awmwa21pmfvz86p-attr-2.4.48-aarch64-unknown-linux-gnu/lib --libexecdir=/nix/store/2wqd9i4wsqdqbz346awmwa21pmfvz86p-attr-2.4.48-aarch64-unknown-linux-gnu/libexec --localedir=/nix/store/2wqd9i4wsqdqbz346awmwa21pmfvz86p-attr-2.4.48-aarch64-unknown-linux-gnu/share/locale --build=x86_64-apple-darwin --host=aarch64-unknown-linux-gnu
checking for a BSD-compatible install... /nix/store/v5b3qzcmcnvvbb9c4yjrc1ka2r9q57jz-coreutils-8.31/bin/install -c
checking whether build environment is sane... yes
checking for aarch64-unknown-linux-gnu-strip... aarch64-unknown-linux-gnu-strip
checking for a thread-safe mkdir -p... /nix/store/v5b3qzcmcnvvbb9c4yjrc1ka2r9q57jz-coreutils-8.31/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether make supports nested variables... (cached) yes
checking for aarch64-unknown-linux-gnu-gcc... aarch64-unknown-linux-gnu-gcc
source root is gmp-6.1.2
setting SOURCE_DATE_EPOCH to timestamp 1481903147 of file gmp-6.1.2/mini-gmp/tests/testutils.h
patching sources
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
configuring
fixing libtool script ./ltmain.sh
configure flags: --disable-static --prefix=/nix/store/p92wfwap8flh4q1bsz10sqq5parkjzgy-gmp-6.1.2-aarch64-unknown-linux-gnu --bindir=/nix/store/p92wfwap8flh4q1bsz10sqq5parkjzgy-gmp-6.1.2-aarch64-unknown-linux-gnu/bin --sbindir=/nix/store/p92wfwap8flh4q1bsz10sqq5parkjzgy-gmp-6.1.2-aarch64-unknown-linux-gnu/sbin --includedir=/nix/store/f6kcx9syyfywj9zb7g4zyrjw53ygw8wl-gmp-6.1.2-aarch64-unknown-linux-gnu-dev/include --oldincludedir=/nix/store/f6kcx9syyfywj9zb7g4zyrjw53ygw8wl-gmp-6.1.2-aarch64-unknown-linux-gnu-dev/include --mandir=/nix/store/p92wfwap8flh4q1bsz10sqq5parkjzgy-gmp-6.1.2-aarch64-unknown-linux-gnu/share/man --infodir=/nix/store/xh5q3pbjj4y9d8mbkly9hpjczw5y4lzv-gmp-6.1.2-aarch64-unknown-linux-gnu-info/share/info --docdir=/nix/store/p92wfwap8flh4q1bsz10sqq5parkjzgy-gmp-6.1.2-aarch64-unknown-linux-gnu/share/doc/gmp --libdir=/nix/store/p92wfwap8flh4q1bsz10sqq5parkjzgy-gmp-6.1.2-aarch64-unknown-linux-gnu/lib --libexecdir=/nix/store/p92wfwap8flh4q1bsz10sqq5parkjzgy-gmp-6.1.2-aarch64-unknown-linux-gnu/libexec --localedir=/nix/store/p92wfwap8flh4q1bsz10sqq5parkjzgy-gmp-6.1.2-aarch64-unknown-linux-gnu/share/locale --with-pic --enable-cxx --disable-fat --build=x86_64-apple-darwin --build=x86_64-apple-darwin --host=aarch64-unknown-linux-gnu
checking for suffix of executables...
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether aarch64-unknown-linux-gnu-gcc accepts -g... yes
checking for aarch64-unknown-linux-gnu-gcc option to accept ISO C89... none needed
checking build system type... x86_64-apple-darwin
checking host system type... aarch64-unknown-linux-gnu
source root is perl-5.28.2
checking for a BSD-compatible install... /nix/store/v5b3qzcmcnvvbb9c4yjrc1ka2r9q57jz-coreutils-8.31/bin/install -c
checking whether build environment is sane... yes
checking for aarch64-unknown-linux-gnu-strip... aarch64-unknown-linux-gnu-strip
checking for a thread-safe mkdir -p... /nix/store/v5b3qzcmcnvvbb9c4yjrc1ka2r9q57jz-coreutils-8.31/bin/mkdir -p
checking for gawk... gawk
checking whether aarch64-unknown-linux-gnu-gcc understands -c and -o together... yes
checking for style of include used by make... GNU
checking dependency style of aarch64-unknown-linux-gnu-gcc... none
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking ABI=64
checking how to run the C preprocessor... aarch64-unknown-linux-gnu-gcc -E
unpacking source archive /nix/store/6m3x7m1l62adkrphkh5y5d6b33b0p47d-2152db1ea241f796206ab309036be1a7d127b370.tar.gz
checking whether aarch64-unknown-linux-gnu-gcc is gcc... yes
checking for grep that handles long lines and -e... /nix/store/a29kay3kihqmbrbbi8p4k7czqndhy7k7-gnugrep-3.3/bin/grep
checking for egrep... /nix/store/a29kay3kihqmbrbbi8p4k7czqndhy7k7-gnugrep-3.3/bin/grep -E
setting SOURCE_DATE_EPOCH to timestamp 1555683436 of file perl-5.28.2/pod/perldelta.pod
patching sources
applying patch /nix/store/nda6vcdvbfcs24rf6mbh4icp6bl0qlnm-no-sys-dirs-5.26.patch
patching file Configure
Hunk #1 FAILED at 106.
Hunk #2 FAILED at 1337.
Hunk #3 FAILED at 1349.
Hunk #4 FAILED at 1391.
Hunk #5 FAILED at 2446.
Hunk #6 FAILED at 4936.
Hunk #7 FAILED at 8600.
Hunk #8 FAILED at 19900.
8 out of 8 hunks FAILED -- saving rejects to file Configure.rej
patching file ext/Errno/Errno_pm.PL
Hunk #1 succeeded at 123 (offset -3 lines).
patching file hints/freebsd.sh
Hunk #1 succeeded at 127 (offset 8 lines).
patching file hints/linux.sh
Hunk #2 succeeded at 186 with fuzz 1 (offset 27 lines).
Hunk #3 succeeded at 263 (offset -59 lines).
builder for '/nix/store/xbpyz8kh72fiiyyh8iydnji9bb4cfjd9-perl-5.28.2-aarch64-unknown-linux-gnu.drv' failed with exit code 1
cannot build derivation '/nix/store/is6yzfvb6m6jjy079ngf0b44czi0jcg5-openssl-1.1.1c-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
error: build of '/nix/store/is6yzfvb6m6jjy079ngf0b44czi0jcg5-openssl-1.1.1c-aarch64-unknown-linux-gnu.drv' failed
```
**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(marcus): `"home-manager"`
 - channels(root): `"nixpkgs-19.09pre187222.002b853782e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66851
