From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [static] bintools: missing -lz
Date: Wed, 23 Oct 2019 13:27:16 +0000
Message-ID: <71813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71813
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

In `release-19.09` at commit `9ff6916f74e708160ffcb07e5e9a6e41657c1888` the `pkgsStatic` version of the `bintools` package (`binutils-unwrapped`) fails to build due to missing `zlib`:

```
$ nix-build -A pkgsStatic.binutils-unwrapped
these derivations will be built:
  /nix/store/39bg5zkprdkv4m97f1h9276574gy5p4l-binutils-2.31.1-x86_64-unknown-linux-musl.drv
...
/nix/store/0qbl8rbx866x6985l0gj0fq33ssm5m4a-bash-4.4-p23/bin/bash ./libtool  --tag=CC   --mode=link x86_64-unknown-linux-musl-gcc -W -Wall -Wstrict-prototypes -Wmissing-prototypes -Wshadow -Wstack-usage=262144 -Wwrite-strings  -g -O2  -static-libstdc++ -static-libgcc  -o as-new app.o as.o atof-generic.o compress-debug.o cond.o depend.o dwarf2dbg.o dw2gencfi.o ecoff.o ehopt.o expr.o flonum-copy.o flonum-konst.o flonum-mult.o frags.o hash.o input-file.o input-scrub.o listing.o literal.o macro.o messages.o output-file.o read.o remap.o sb.o stabs.o subsegs.o symbols.o write.o config/tc-i386.o config/obj-elf.o config/atof-ieee.o  ../opcodes/libopcodes.la ../bfd/libbfd.la ../libiberty/libiberty.a ./../intl/libintl.a
libtool: link: x86_64-unknown-linux-musl-gcc -W -Wall -Wstrict-prototypes -Wmissing-prototypes -Wshadow -Wstack-usage=262144 -Wwrite-strings -g -O2 -static-libstdc++ -static-libgcc -o as-new app.o as.o atof-generic.o compress-debug.o cond.o depend.o dwarf2dbg.o dw2gencfi.o ecoff.o ehopt.o expr.o flonum-copy.o flonum-konst.o flonum-mult.o frags.o hash.o input-file.o input-scrub.o listing.o literal.o macro.o messages.o output-file.o read.o remap.o sb.o stabs.o subsegs.o symbols.o write.o config/tc-i386.o config/obj-elf.o config/atof-ieee.o  ../opcodes/.libs/libopcodes.a ../bfd/.libs/libbfd.a -lz ../libiberty/libiberty.a ./../intl/libintl.a
/nix/store/8garyfch7wlwf4x5089rq97dh1cz3d42-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: cannot find -lz
```

The reason is that the `pkgconfig` file is incorrect:

```
$ cat $(nix-build -A pkgsStatic.zlib.dev)/lib/pkgconfig/zlib.pc
prefix=/nix/store/s26vjx3xzqy0lzyl9nhdb5m0b6l0h1qs-zlib-1.2.11-x86_64-unknown-linux-musl
exec_prefix=${prefix}
libdir=${exec_prefix}/lib
sharedlibdir=${libdir}
includedir=/nix/store/wnmdgfh0a2bgd0rcb8m6ynscswicfgra-zlib-1.2.11-x86_64-unknown-linux-musl-dev/include

Name: zlib
Description: zlib compression library
Version: 1.2.11

Requires:
Libs: -L${libdir} -L${sharedlibdir} -lz
Cflags: -I${includedir}
~/nixpkgs$ ls /nix/store/s26vjx3xzqy0lzyl9nhdb5m0b6l0h1qs-zlib-1.2.11-x86_64-unknown-linux-musl/lib
ls: cannot access '/nix/store/s26vjx3xzqy0lzyl9nhdb5m0b6l0h1qs-zlib-1.2.11-x86_64-unknown-linux-musl/lib': No such file or directory
```

because the `zlib` derivation outputs its archives to `zlib.static`:

```
...
# If true, a separate .static ouput is created and the .a is moved there.
# In this case `pkg-config` will auto detection will currently not work if the
# .static output is given as `buildInputs` to another package (#66461), because
# the `.pc` file lists only the main output's lib dir.
# If false, and if `{ static = true; }`, the .a stays in the main output.
, splitStaticOutput ? static
...
```

@nh2 can you clarify the intent, and the sentence? The way I parse it now it "if true, then auto detection doesn't work".

The following patch fixes the build but I have no idea if that's how it's intended to be fixed:

``` diff
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 210659289d1..841446694a0 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation {
   ] ++ lib.optionals stdenv.targetPlatform.isiOS [
     autoreconfHook
   ];
-  buildInputs = [ zlib gettext ];
+  buildInputs = [ zlib gettext ] ++ lib.optional stdenv.hostPlatform.isMusl zlib.static ;

   inherit noSysDirs;
```

(also note that this'll only work on Linux because `isMusl` will be `false` on Darwin)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71813
