From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-bootstrap-tools-cross.nix build failure
Date: Thu, 14 May 2015 12:32:42 +0000
Message-ID: <7834.c102023237@nixpkgs.nixlore.dev>
In-Reply-To: <7834@nixpkgs.nixlore.dev>
References: <7834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7834#issuecomment-102023237
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next build error:

```
$ nix-build ./pkgs/stdenv/linux/make-bootstrap-tools-cross.nix -A armv7l
...
checking for sysctl... (cached) yes
checking for sys/sysctl.h... (cached) yes
checking whether we can get the system boot time... mv -f .deps/format.Tpo .deps/format.Plo
/nix/store/dbxpkswwc7rh6g1iy6dwqklzw39hihb1-bash-4.3-p33/bin/bash ./libtool --tag=CC   --mode=compile armv7l-unknown-linux-gnueabi-gcc -DHAVE_CONFIG_H -I. -I. -I. -I./../include  -DHAVE_bfd_elf32_littlearm_vec -DHAVE_bfd_elf32_bigarm_vec -DHAVE_bfd_elf32_little_generic_vec -DHAVE_bfd_elf32_big_generic_vec -DHAVE_plugin_vec  -DBINDIR='"/nix/store/2v5g5jaxpgc4qzb9g3ff246i72f4d40c-binutils-2.23.1-armv7l-unknown-linux-gnueabi/bin"'  -W -Wall -Wstrict-prototypes -Wmissing-prototypes -Wshadow -Werror -g -O2 -MT init.lo -MD -MP -MF .deps/init.Tpo -c -o init.lo init.c
libtool: compile:  armv7l-unknown-linux-gnueabi-gcc -DHAVE_CONFIG_H -I. -I. -I. -I./../include -DHAVE_bfd_elf32_littlearm_vec -DHAVE_bfd_elf32_bigarm_vec -DHAVE_bfd_elf32_little_generic_vec -DHAVE_bfd_elf32_big_generic_vec -DHAVE_plugin_vec -DBINDIR=\"/nix/store/2v5g5jaxpgc4qzb9g3ff246i72f4d40c-binutils-2.23.1-armv7l-unknown-linux-gnueabi/bin\" -W -Wall -Wstrict-prototypes -Wmissing-prototypes -Wshadow -Werror -g -O2 -MT init.lo -MD -MP -MF .deps/init.Tpo -c init.c  -fPIC -DPIC -o .libs/init.o
yes
checking POSIX termios... (cached) yes
checking whether use of TIOCGWINSZ requires sys/ioctl.h... (cached) yes
checking whether termios.h needs _XOPEN_SOURCE... builder for ‘/nix/store/wpfcsccqnaxcrdrcvbgb6qpbw2nkp13h-gnugrep-2.21-armv7l-unknown-linux-gnueabi.drv’ failed with exit code 77
cannot build derivation ‘/nix/store/i0v6hxyx75pbmvmbxpxjn0n02i2w7f6z-build.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/i0v6hxyx75pbmvmbxpxjn0n02i2w7f6z-build.drv’ failed

```

Oh, something weird has happened to my nix builder now. When I run it again (this time with "-K" to debug the build) I get that "exit code 77" thing but at a different place:

```
$ nix-build ./pkgs/stdenv/linux/make-bootstrap-tools-cross.nix -A armv7l
...
checking for unistd.h... yes
checking for sys/types.h... note: keeping build directory ‘/tmp/nix-build-gnugrep-2.21-armv7l-unknown-linux-gnueabi.drv-2’
builder for ‘/nix/store/wpfcsccqnaxcrdrcvbgb6qpbw2nkp13h-gnugrep-2.21-armv7l-unknown-linux-gnueabi.drv’ failed with exit code 77
note: keeping build directory ‘/tmp/nix-build-isl-0.14-armv7l-unknown-linux-gnueabi.drv-2’
error (ignored): cannot unlink ‘/nix/store/rb99206vij8vay1wzmfm0i91dxqwinh6-isl-0.14-armv7l-unknown-linux-gnueabi.drv.chroot/bin/sh’: Device or resource busy
note: keeping build directory ‘/tmp/nix-build-binutils-2.23.1-armv7l-unknown-linux-gnueabi.drv-2’
error (ignored): cannot unlink ‘/nix/store/d596kanc06663ac3dshd896qxqqdj5bs-binutils-2.23.1-armv7l-unknown-linux-gnueabi.drv.chroot/bin/sh’: Device or resource busy
cannot build derivation ‘/nix/store/i0v6hxyx75pbmvmbxpxjn0n02i2w7f6z-build.drv’: 1 dependencies couldn't be built
```
