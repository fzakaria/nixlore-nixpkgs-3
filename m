From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Fri, 21 Sep 2018 07:00:08 +0000
Message-ID: <46534.c423434226@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-423434226
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 jdk8 build with sandboxing:
```
make[2]: Entering directory '/private/tmp/nix-build-audit-2.8.4-x86_64-linux-gnu.drv-0/audit-2.8.4/lib'
clang -DHAVE_CONFIG_H -I. -I..  -I. -I.. -I../auparse  '-DTABLE_H="actiontab.h"' -g -O2 -c -o gen_actiontabs_h-gen_tables.o `test -f 'gen_tables.c' || echo './'`gen_tables.c
cp: missing destination file operand after '//nix/store/sqg5qky9a25bi4jk7yfar1b5p63b2llx-attr-2.4.47-x86_64-linux-gnu/lib/'
Try 'cp --help' for more information.
gen_tables.c:28:10: fatal error: 'linux/net.h' file not found
#include <linux/net.h>
         ^~~~~~~~~~~~~
1 error generated.
make[2]: *** [Makefile:903: gen_actiontabs_h-gen_tables.o] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-audit-2.8.4-x86_64-linux-gnu.drv-0/audit-2.8.4/lib'
make[1]: *** [Makefile:467: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-audit-2.8.4-x86_64-linux-gnu.drv-0/audit-2.8.4'
make: *** [Makefile:399: all] Error 2
  CC       control_symbols.lo
builder for '/nix/store/akavm310hvv26i2hjvpsgb5k2244p0p1-audit-2.8.4-x86_64-linux-gnu.drv' failed with exit code 2
building '/nix/store/sgdq4fz3cfv4k0qnipdx6r54xdbx9p6q-bash-4.4-p23-x86_64-linux-gnu.drv'...
cannot build derivation '/nix/store/lhslfg9xr8v8idk5054fxkyps6jv72z1-systemd-239-x86_64-linux-gnu.drv': 1 dependencies couldn't be built
building '/nix/store/sw547jwrj0ickzvabqyjpcib5vibdr88-videoproto-2.3.3-x86_64-linux-gnu.drv'...
cannot build derivation '/nix/store/2mrlxnqpha9n01ilhhq36bzydsbi15xh-cups-2.2.6-x86_64-linux-gnu.drv': 1 dependencies couldn't be built
building '/nix/store/qn36klkb1zx4jil32wksq84l975wd34k-damageproto-1.2.1-x86_64-linux-gnu.drv'...
building '/nix/store/4i9inr806hi9vdgjqqfjd3kwbwlf15hg-db-4.8.30-x86_64-linux-gnu.drv'...
building '/nix/store/zr4d5m55p6xwsgsdlpp21d0mvaq672f4-db-5.3.28-x86_64-linux-gnu.drv'...
cannot build derivation '/nix/store/3iajsv39x5n95yhd4km6sa1ljpx267x0-dbus-1.12.10-x86_64-linux-gnu.drv': 1 dependencies couldn't be built
building '/nix/store/xc5ifhc5cdx2cfgihw0pcpf9a39vrbw3-docbook-xml-4.1.2-x86_64-linux-gnu.drv'...
cannot build derivation '/nix/store/pb50lzsnqqf7ppkxlf7s0j54vjr5hhpb-polkit-0.115-x86_64-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f5wwcq0i2fl3fvl6cnw4p4dhr8gdayrz-openjdk-8u181b13-x86_64-linux-gnu.drv': 1 dependencies couldn't be built
error: build of '/nix/store/f5wwcq0i2fl3fvl6cnw4p4dhr8gdayrz-openjdk-8u181b13-x86_64-linux-gnu.drv' failed
```
