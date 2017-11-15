From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Wed, 15 Nov 2017 10:51:10 +0000
Message-ID: <30882.c344556486@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#issuecomment-344556486
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have created a branch with some package fixes at https://github.com/NixOS/nixpkgs/compare/master...htwg-syslab:htwg-syso-staging-3. This comment describes some of the issues I've fixed or worked around.

### Errors introduced by a change in toolchain prefix or component name

#### gnu-efi doesn't find *ar* (native build)
```
build flags: SHELL=/nix/store/f63hcym6i59jvpif3h77nkgh8mgv8w09-bash-4.4-p12/bin/bash PREFIX=\$\{out\} CC=x86_64-unknown-linux-gnu-gcc AS=x86_64-unknown-linux-gnu-as LD=x86_64-unknown-linux-gnu-ld AR=x86_64-unknown-linux-gnu-ar RANLIB=x86_64-unknown-linux-gnu-ranlib OBJCOPY=x86_64-unknown-linux-gnu-objcopy
mkdir -p /tmp/nix-build-gnu-efi-3.0.5.drv-0/gnu-efi-3.0.5/x86_64/lib
make -C /tmp/nix-build-gnu-efi-3.0.5.drv-0/gnu-efi-3.0.5/x86_64/lib -f /tmp/nix-build-gnu-efi-3.0.5.drv-0/gnu-efi-3.0.5/lib/Makefile SRCDIR=/tmp/nix-build-gnu-efi-3.0.5.drv-0/gnu-efi-3.0.5/lib ARCH=x86_64
make[1]: Entering directory '/tmp/nix-build-gnu-efi-3.0.5.drv-0/gnu-efi-3.0.5/x86_64/lib'
for sdir in ia32 x86_64 ia64 aarch64 arm mips64el runtime; do mkdir -p $sdir; done
x86_64-unknown-linux-gnu-gcc -I/tmp/nix-build-gnu-efi-3.0.5.drv-0/gnu-efi-3.0.5/lib -I/tmp/nix-build-gnu-efi-3.0.5.drv-0/gnu-efi-3.0.5/lib/../inc -I/tmp/nix-build-gnu-efi-3.0.5.drv-0/gnu-efi-3.0.5/lib/../inc/x86_64 -I/tmp/nix-build-gnu-efi-3.0.5.drv-0/gnu-efi-3.0.5/lib/../inc/protocol -mno-red-zone -fpic  -g -O2 -Wall -Wextra -Werror -fshort-wchar -fno-strict-aliasing -fno-merge-constants -ffreestanding -fno-stack-protector -fno-stack-check -DCONFIG_x86_64 -DGNU_EFI_USE_MS_ABI -maccumulate-outgoing-args --std=c11 -c /tmp/nix-build-gnu-efi-3.0.5.drv-0/gnu-efi-3.0.5/lib/boxdraw.c -o boxdraw.o
x86_64-unknown-linux-gnu-ar rv -U libefi.a boxdraw.o
/nix/store/f63hcym6i59jvpif3h77nkgh8mgv8w09-bash-4.4-p12/bin/bash: x86_64-unknown-linux-gnu-ar: command not found
make[1]: *** [<builtin>: libefi.a(boxdraw.o)] Error 127
rm boxdraw.o
make[1]: Leaving directory '/tmp/nix-build-gnu-efi-3.0.5.drv-0/gnu-efi-3.0.5/x86_64/lib'
make: *** [Makefile:79: lib] Error 2
builder for ‘/nix/store/02lzf8j95rwmsgk0i2k99pr3w4yfrgz2-gnu-efi-3.0.5.drv’ failed with exit code 2
building path(s) ‘/nix/store/51f3jaff0kb2h1zlb3vcjz8cmh3q8wcx-pcre2-10.23-doc’, ‘/nix/store/9br46xichkrqvipmgx7qb971iq9m8c04-pcre2-10.23-devdoc’, ‘/nix/store/b2ddgnjzyw15d6hq5vd2gp5bq984q1ws-pcre2-10.23’, ‘/nix/store/c43j4iphkba06d6gg7dj8bdhdj115mjy-pcre2-10.23-man’, ‘/nix/store/c75yfm5b699q6fwgg9sgxmb3scd025il-pcre2-10.23-dev’, ‘/nix/store/hvy50x6d61ll8idwkwx4sjz54gchr2df-pcre2-10.23-bin’
cannot build derivation ‘/nix/store/2cnjmfkxafm7jh4hqrwdh48z2pxp2psh-systemd-234.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/d4zpa3ypcclzz3xb0wycqc1l6z3y6f5f-cups-2.2.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/p4s6sznwq139z9wm0w7bnzkk6rh5jh0f-dbus-1.10.22.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0jfskwzwq3h2iwnd1l7hgw378qkyyqai-libusb-1.0.20.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/pyn1y92agbcnwv48bvr6w5bbfc5f147w-util-linux-2.30.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/pyn1y92agbcnwv48bvr6w5bbfc5f147w-util-linux-2.30.drv’ failed
```
This is because the gnuefi expressions assume that `"AR=${stdenv.cc.prefix}ar"`. In case of x86_64 this should be `"AR=${stdenv.cc.prefix}gcc-ar"`. I haven't tested other architectures yet, but I will test aarch64.

#### rustc bootstrap expects can't find ar
[Rust 1.17 uses heuristics to figure out the `ar` path](https://github.com/rust-lang/rust/blob/1.17.0/src/build_helper/lib.rs#L96-L102), so we have to provide a binary which doesn't contain the extra *gcc-*. I have [worked around it using makeWrapper](https://github.com/htwg-syslab/nixpkgs/commit/ba44a07c63cef713c8c2670e5e124aae0411b206), which is enough to showcase the issue and possible solution.

### Derivations with dependencies in  `nativeBuildInputs` that should be in `buildInputs`
The following errors can be fixed by adding `nativeBuildInputs` to `buildInputs`. This is OK to verify that the derivations are able to build. For the final merge a more detailed distinction could be made.

#### motif doesn't compile (native build)
```
libtool: link: x86_64-unknown-linux-gnu-gcc -fno-strict-aliasing -o wmluiltok wmluiltok.o  -lXp -L/nix/store/cz5fmygagranqcskvrmh2liqcsy64qf7-freetype-2.7.1/lib -L/nix/store/g10fl65rpzvxp8bxx3gdkcfv6fyj5ph6-fontconfig-2.12.1-lib/lib -L/nix/store/b2ncdq5pdkyqipzfj3wipnakvxjslvg2-zlib-1.2.11/lib -L/nix/store/grlwasr5xkhcqvqba7xng31gbz2fg4m2-bzip2-1.0.6.0.1/lib -L/nix/store/awj4f53hmgp0zgab9i5ivid09njb42qs-libpng-apng-1.6.31/lib -L/nix/store/nf1624bg2g64x734nd17y57vvlw80dwr-expat-2.2.4/lib -L/nix/store/4fk9a0aaxn031m3b98xh0pb5ql4dsl51-libXft-2.3.2/lib /nix/store/4fk9a0aaxn031m3b98xh0pb5ql4dsl51-libXft-2.3.2/lib/libXft.so -L/nix/store/5g1yighvxsvgwlk085cx6vjhy7v5yrnr-libX11-1.6.5/lib -L/nix/store/22i2qssxs0533f6mfyajxfx0bprb2h1k-libXrender-0.9.10/lib -L/nix/store/w8rz4qv0hkw69jcb8bss8gnid4arlajn-libxcb-1.12/lib -L/nix/store/xvf6bpgffyaxsfqhxwzvcy0gygw2yxjw-libXau-1.0.8/lib -L/nix/store/akihgsysz1pldss7pfysjxz04vgz4cnq-libXdmcp-1.1.2/lib /nix/store/g10fl65rpzvxp8bxx3gdkcfv6fyj5ph6-fontconfig-2.12.1-lib/lib/libfontconfig.so /nix/store/nf1624bg2g64x734nd17y57vvlw80dwr-expat-2.2.4/lib/libexpat.so /nix/store/22i2qssxs0533f6mfyajxfx0bprb2h1k-libXrender-0.9.10/lib/libXrender.so /nix/store/5g1yighvxsvgwlk085cx6vjhy7v5yrnr-libX11-1.6.5/lib/libX11.so /nix/store/w8rz4qv0hkw69jcb8bss8gnid4arlajn-libxcb-1.12/lib/libxcb.so /nix/store/xvf6bpgffyaxsfqhxwzvcy0gygw2yxjw-libXau-1.0.8/lib/libXau.so /nix/store/akihgsysz1pldss7pfysjxz04vgz4cnq-libXdmcp-1.1.2/lib/libXdmcp.so -ldl /nix/store/cz5fmygagranqcskvrmh2liqcsy64qf7-freetype-2.7.1/lib/libfreetype.so /nix/store/grlwasr5xkhcqvqba7xng31gbz2fg4m2-bzip2-1.0.6.0.1/lib/libbz2.so -ljpeg /nix/store/awj4f53hmgp0zgab9i5ivid09njb42qs-libpng-apng-1.6.31/lib/libpng16.so -lz -lm -pthread -Wl,-rpath -Wl,/nix/store/4fk9a0aaxn031m3b98xh0pb5ql4dsl51-libXft-2.3.2/lib -Wl,-rpath -Wl,/nix/store/g10fl65rpzvxp8bxx3gdkcfv6fyj5ph6-fontconfig-2.12.1-lib/lib -Wl,-rpath -Wl,/nix/store/nf1624bg2g64x734nd17y57vvlw80dwr-expat-2.2.4/lib -Wl,-rpath -Wl,/nix/store/22i2qssxs0533f6mfyajxfx0bprb2h1k-libXrender-0.9.10/lib -Wl,-rpath -Wl,/nix/store/5g1yighvxsvgwlk085cx6vjhy7v5yrnr-libX11-1.6.5/lib -Wl,-rpath -Wl,/nix/store/w8rz4qv0hkw69jcb8bss8gnid4arlajn-libxcb-1.12/lib -Wl,-rpath -Wl,/nix/store/xvf6bpgffyaxsfqhxwzvcy0gygw2yxjw-libXau-1.0.8/lib -Wl,-rpath -Wl,/nix/store/akihgsysz1pldss7pfysjxz04vgz4cnq-libXdmcp-1.1.2/lib -Wl,-rpath -Wl,/nix/store/cz5fmygagranqcskvrmh2liqcsy64qf7-freetype-2.7.1/lib -Wl,-rpath -Wl,/nix/store/grlwasr5xkhcqvqba7xng31gbz2fg4m2-bzip2-1.0.6.0.1/lib -Wl,-rpath -Wl,/nix/store/awj4f53hmgp0zgab9i5ivid09njb42qs-libpng-apng-1.6.31/lib -Wl,-rpath -Wl,/nix/store/4fk9a0aaxn031m3b98xh0pb5ql4dsl51-libXft-2.3.2/lib -Wl,-rpath -Wl,/nix/store/g10fl65rpzvxp8bxx3gdkcfv6fyj5ph6-fontconfig-2.12.1-lib/lib -Wl,-rpath -Wl,/nix/store/nf1624bg2g64x734nd17y57vvlw80dwr-expat-2.2.4/lib -Wl,-rpath -Wl,/nix/store/22i2qssxs0533f6mfyajxfx0bprb2h1k-libXrender-0.9.10/lib -Wl,-rpath -Wl,/nix/store/5g1yighvxsvgwlk085cx6vjhy7v5yrnr-libX11-1.6.5/lib -Wl,-rpath -Wl,/nix/store/w8rz4qv0hkw69jcb8bss8gnid4arlajn-libxcb-1.12/lib -Wl,-rpath -Wl,/nix/store/xvf6bpgffyaxsfqhxwzvcy0gygw2yxjw-libXau-1.0.8/lib -Wl,-rpath -Wl,/nix/store/akihgsysz1pldss7pfysjxz04vgz4cnq-libXdmcp-1.1.2/lib -Wl,-rpath -Wl,/nix/store/cz5fmygagranqcskvrmh2liqcsy64qf7-freetype-2.7.1/lib -Wl,-rpath -Wl,/nix/store/grlwasr5xkhcqvqba7xng31gbz2fg4m2-bzip2-1.0.6.0.1/lib -Wl,-rpath -Wl,/nix/store/awj4f53hmgp0zgab9i5ivid09njb42qs-libpng-apng-1.6.31/lib
/nix/store/hsqwnkn1wjpv7i32p0yzqda5d3wric8h-glibc-2.25-49/lib/crt1.o: In function `_start':
/tmp/nix-build-glibc-2.25-49.drv-0/glibc-2.25/csu/../sysdeps/x86_64/start.S:110: undefined reference to `main'
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:495: wmluiltok] Error 1
make[2]: Leaving directory '/tmp/nix-build-motif-2.3.6.drv-0/motif-2.3.6/tools/wml'
make[1]: *** [Makefile:394: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-motif-2.3.6.drv-0/motif-2.3.6/tools'
make: *** [Makefile:451: all-recursive] Error 1
builder for ‘/nix/store/28jqh4i9rbbnvv33xhrf0av1b7lcnxx5-motif-2.3.6.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/n00z408ygpayqc54kx44jwgkzprpnl12-ddd-3.3.12.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/n00z408ygpayqc54kx44jwgkzprpnl12-ddd-3.3.12.drv’ failed
```
#### lldb cannot find PythonLibs (native build)
```
-- Found PythonInterp: 
CMake Error at /nix/store/kdzmpsgwnggd71iv2zpkzjp460dwdfin-cmake-3.9.2/share/cmake-3.9/Modules/FindPackageHandleStandardArgs.cmake:137 (message):
  Could NOT find PythonLibs (missing: PYTHON_LIBRARIES PYTHON_INCLUDE_DIRS)
Call Stack (most recent call first):
  /nix/store/kdzmpsgwnggd71iv2zpkzjp460dwdfin-cmake-3.9.2/share/cmake-3.9/Modules/FindPackageHandleStandardArgs.cmake:377 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/kdzmpsgwnggd71iv2zpkzjp460dwdfin-cmake-3.9.2/share/cmake-3.9/Modules/FindPythonLibs.cmake:262 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  cmake/modules/LLDBConfig.cmake:179 (find_package)
  CMakeLists.txt:4 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-lldb-4.0.1.drv-0/lldb-4.0.1.src/build/CMakeFiles/CMakeOutput.log".
builder for ‘/nix/store/8a6mf3q6r8czwygbhaxyyvyfb0v1mpzh-lldb-4.0.1.drv’ failed with exit code 1
error: build of ‘/nix/store/8a6mf3q6r8czwygbhaxyyvyfb0v1mpzh-lldb-4.0.1.drv’ failed
```
#### gvfs can't find ltdl
```
/nix/store/6pv8f8mmhyfig4m6s9ach9mvvwc98d2k-binutils-2.28.1/bin/ld: cannot find -lltdl
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:1453: gvfsd-gphoto2] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/tmp/nix-build-gvfs-1.30.1.drv-0/gvfs-1.30.1/daemon'
make[2]: *** [Makefile:3050: all-recursive] Error 1
make[2]: Leaving directory '/tmp/nix-build-gvfs-1.30.1.drv-0/gvfs-1.30.1/daemon'
make[1]: *** [Makefile:527: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-gvfs-1.30.1.drv-0/gvfs-1.30.1'
make: *** [Makefile:459: all] Error 2
builder for ‘/nix/store/c96rv8xyvkfcfrbjnzyvhxpa712k0i4a-gvfs-1.30.1.drv’ failed with exit code 2
```
#### spice cannot find spice-protocol (native build)
I fixed this by adding `spice_protocol` to `buildInputs` in addition to `nativeBuildInputs` where it's already contained. I'd appreciate an explanation for this and if this is the correct approach.

#### spice fails to link against dependencies (native build)
```
/nix/store/6pv8f8mmhyfig4m6s9ach9mvvwc98d2k-binutils-2.28.1/bin/ld: cannot find -lgssapi_krb5
/nix/store/6pv8f8mmhyfig4m6s9ach9mvvwc98d2k-binutils-2.28.1/bin/ld: cannot find -lkrb5
/nix/store/6pv8f8mmhyfig4m6s9ach9mvvwc98d2k-binutils-2.28.1/bin/ld: cannot find -lk5crypto
/nix/store/6pv8f8mmhyfig4m6s9ach9mvvwc98d2k-binutils-2.28.1/bin/ld: cannot find -lcom_err
collect2: error: ld returned 1 exit status
make[4]: *** [Makefile:712: libspice-server.la] Error 1
make[4]: Leaving directory '/tmp/nix-build-spice-0.13.3.drv-0/spice-0.13.3/server'
make[3]: *** [Makefile:829: all-recursive] Error 1
make[3]: Leaving directory '/tmp/nix-build-spice-0.13.3.drv-0/spice-0.13.3/server'
make[2]: *** [Makefile:626: all] Error 2
make[2]: Leaving directory '/tmp/nix-build-spice-0.13.3.drv-0/spice-0.13.3/server'
make[1]: *** [Makefile:519: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-spice-0.13.3.drv-0/spice-0.13.3'
make: *** [Makefile:428: all] Error 2
builder for ‘/nix/store/633a47b4awh7rk6kdq0csxivrvp4ic67-spice-0.13.3.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/sv5dn2hllkpf7xbrilmn3phwj8yz0m9h-qemu-2.9.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/sv5dn2hllkpf7xbrilmn3phwj8yz0m9h-qemu-2.9.1.drv’ failed
```
Adding `spice_protocol` to `buildInputs` fixes this.
