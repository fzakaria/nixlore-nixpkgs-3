From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build 32-bit json-glib on machine with large XFS filesystem
Date: Sat, 07 Sep 2019 02:39:44 +0000
Message-ID: <68241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68241
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On a build machine with a 4TB XFS filesystem, I am unable to build steam and appimage-run because the x86_32 build of json-glib fails:

```
unpacking sources
unpacking source archive /nix/store/0shi8pwxy8wbsdffg6j4kys8sigr221a-json-glib-1.4.4.tar.xz
source root is json-glib-1.4.4
setting SOURCE_DATE_EPOCH to timestamp 1537218756 of file json-glib-1.4.4/po/zh_TW.po
patching sources
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/i6mxfcmvlyi3cc367zfiv3cacbkqmlkd-json-glib-1.4.4/lib --libexecdir=/nix/store/i6mxfcmvlyi3cc367zfiv3cacbkqmlkd-json-glib-1.4.4/libexec         --bindir=/nix/store/i6mxfcmvlyi3cc367zfiv3cacbkqmlkd-json-glib-1.4.4/bin --sbindir=/nix/store/i6mxfcmvlyi3cc367zfiv3cacbkqmlkd-json-glib-1.4.4/sbin         --includedir=/nix/store/ghjwchh5mpblxlfq16j2r5aw415va49g-json-glib-1.4.4-dev/include         --mandir=/nix/store/i6mxfcmvlyi3cc367zfiv3cacbkqmlkd-json-glib-1.4.4/share/man --infodir=/nix/store/i6mxfcmvlyi3cc367zfiv3cacbkqmlkd-json-glib-1.4.4/share/info         --localedir=/nix/store/i6mxfcmvlyi3cc367zfiv3cacbkqmlkd-json-glib-1.4.4/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/i6mxfcmvlyi3cc367zfiv3cacbkqmlkd-json-glib-1.4.4
The Meson build system
Version: 0.51.2
Source dir: /build/json-glib-1.4.4
Build dir: /build/json-glib-1.4.4/build
Build type: native build
DEPRECATION: Duplicated values in array option is deprecated. This will become a hard error in the future.
DEPRECATION: Duplicated values in array option is deprecated. This will become a hard error in the future.
DEPRECATION: Duplicated values in array option is deprecated. This will become a hard error in the future.
Project name: json-glib
Project version: 1.4.4
C compiler for the host machine: /nix/store/5bvkmq6s0inz0by1racif1jpr2gi7win-gcc-wrapper-7.4.0/bin/cc (gcc 7.4.0 "gcc (GCC) 7.4.0")
DEPRECATION: Duplicated values in array option is deprecated. This will become a hard error in the future.
Build machine cpu family: x86
Build machine cpu: i686
Found pkg-config: /nix/store/6qscilmrkibizn5rnvjqs19xa53lkxzr-pkg-config-0.29.2/bin/pkg-config (0.29.2)
Run-time dependency gobject-2.0 found: YES 2.60.6
Run-time dependency gio-2.0 found: YES 2.60.6
Has header "unistd.h" : YES
Compiler for C supports arguments -Wcast-align: YES
Compiler for C supports arguments -Wlogical-op: YES
Compiler for C supports arguments -Wmissing-declarations: YES
Compiler for C supports arguments -Wmissing-format-attribute: YES
Compiler for C supports arguments -Wmissing-prototypes: YES
Compiler for C supports arguments -Wmissing-noreturn: YES
Compiler for C supports arguments -Wold-style-definition: YES
Compiler for C supports arguments -Wpointer-arith: YES
Compiler for C supports arguments -Wshadow: YES
Compiler for C supports arguments -Wstrict-prototypes: YES
Compiler for C supports arguments -Wunused: YES
Compiler for C supports arguments -Wno-discarded-qualifiers -Wdiscarded-qualifiers: YES
Compiler for C supports arguments -Wno-int-conversion -Wint-conversion: YES
Compiler for C supports arguments -fno-strict-aliasing: YES
Compiler for C supports arguments -Wno-uninitialized -Wuninitialized: YES
Compiler for C supports arguments -Werror=address: YES
Compiler for C supports arguments -Werror=array-bounds: YES
Compiler for C supports arguments -Werror=empty-body: YES
Compiler for C supports arguments -Werror=format=2: YES
Compiler for C supports arguments -Werror=implicit: YES
Compiler for C supports arguments -Werror=init-self: YES
Compiler for C supports arguments -Werror=int-to-pointer-cast: YES
Compiler for C supports arguments -Werror=main: YES
Compiler for C supports arguments -Werror=missing-braces: YES
Compiler for C supports arguments -Werror=nested-externs: YES
Compiler for C supports arguments -Werror=nonnull: YES
Compiler for C supports arguments -Werror=pointer-to-int-cast: YES
Compiler for C supports arguments -Werror=return-type: YES
Compiler for C supports arguments -Werror=sequence-point: YES
Compiler for C supports arguments -Werror=trigraphs: YES
Compiler for C supports arguments -Werror=undef: YES
Compiler for C supports arguments -Werror=write-strings: YES
Compiler for C supports arguments -fvisibility=hidden: YES
WARNING: -Wl,-Bsymbolic looks like a linker argument, but has_argument and other similar methods only support checking compiler arguments. Using them to check linker arguments are never supported, and results are likely to be wrong regardless of the compiler you are using. has_link_argument or other similar method can be used instead.
Compiler for C supports arguments -Wl,-Bsymbolic: YES
WARNING: -Wl,-z,relro looks like a linker argument, but has_argument and other similar methods only support checking compiler arguments. Using them to check linker arguments are never supported, and results are likely to be wrong regardless of the compiler you are using. has_link_argument or other similar method can be used instead.
Compiler for C supports arguments -Wl,-z,relro: YES
WARNING: -Wl,-z,now looks like a linker argument, but has_argument and other similar methods only support checking compiler arguments. Using them to check linker arguments are never supported, and results are likely to be wrong regardless of the compiler you are using. has_link_argument or other similar method can be used instead.
Compiler for C supports arguments -Wl,-z,now: YES
DEPRECATION: Project targetting '>= 0.40.1' but tried to use feature deprecated since '0.48.0': python3 module
Configuring config.h using configuration
WARNING: Project targetting '>= 0.40.1' but tried to use feature introduced in '0.50.0': install arg in configure_file
Configuring json-version.h using configuration
Program g-ir-scanner found: YES (/nix/store/kdssb3fp08mwrmwx5ywb0xylyk081afr-gobject-introspection-1.60.2-dev/bin/g-ir-scanner)
Found pkg-config: /nix/store/6qscilmrkibizn5rnvjqs19xa53lkxzr-pkg-config-0.29.2/bin/pkg-config (0.29.2)
Configuring gtkdocentities.ent using configuration
Run-time dependency glib-2.0 found: YES 2.60.6
Program xsltproc found: NO
Build targets in project: 38
WARNING: Project specifies a minimum meson_version '>= 0.40.1' but uses features which were added in newer versions:
 * 0.50.0: {'install arg in configure_file'}
WARNING: Deprecated features used:
 * 0.48.0: {'python3 module'}
Option buildtype is: plain [default: debugoptimized]
Found ninja-1.9.0 at /nix/store/jcvllscc3xg69dr7iy7vn35i2kc60jlw-ninja-1.9.0/bin/ninja
ninja: error: loading 'build.ninja': Value too large for defined data type
WARNING: Could not create compilation database.
meson: enabled parallel building
building
build flags: -j8 -l8
ninja: error: loading 'build.ninja': Value too large for defined data type
builder for '/nix/store/pira4wrp4v20qwaphf8gsq5ygy27wy8v-json-glib-1.4.4.drv' failed with exit code 1
```

I believe this is because of a ninja problem related to 64-bit inodes: https://github.com/ninja-build/ninja/issues/829

On another machine with a 1TB XFS filesystem, the build succeeds.

**To Reproduce**
Steps to reproduce the behavior:
1. On a machine with a large XFS filesystem (= 64-bit inodes), run:
    ```
    nix-build --builders '' https://github.com/NixOS/nixpkgs/archive/master.tar.gz --argstr system i686-linux -A json-glib
    ```
2. Observe:

```
...
Build targets in project: 38
WARNING: Project specifies a minimum meson_version '>= 0.40.1' but uses features which were added in newer versions:
 * 0.50.0: {'install arg in configure_file'}
WARNING: Deprecated features used:
 * 0.48.0: {'python3 module'}
Option buildtype is: plain [default: debugoptimized]
Found ninja-1.9.0 at /nix/store/jcvllscc3xg69dr7iy7vn35i2kc60jlw-ninja-1.9.0/bin/ninja
ninja: error: loading 'build.ninja': Value too large for defined data type
WARNING: Could not create compilation database.
meson: enabled parallel building
building
build flags: -j8 -l8
ninja: error: loading 'build.ninja': Value too large for defined data type
builder for '/nix/store/pira4wrp4v20qwaphf8gsq5ygy27wy8v-json-glib-1.4.4.drv' failed with exit code 1
error: build of '/nix/store/pira4wrp4v20qwaphf8gsq5ygy27wy8v-json-glib-1.4.4.drv' failed
```

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.65-hardened, NixOS, 19.09.git.4816fb0 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68241
