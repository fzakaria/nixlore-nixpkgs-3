From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Tue, 18 Sep 2018 06:42:32 +0000
Message-ID: <46534.c422273946@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-422273946
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nodejs-10_x:
```sh
$ nix build -f cross.nix nodejs-10_x
builder for '/nix/store/akavm310hvv26i2hjvpsgb5k2244p0p1-audit-2.8.4-x86_64-linux-gnu.drv' failed with exit code 2; last 10 log lines:
  clang -DHAVE_CONFIG_H -I. -I..  -I. -I.. -I../auparse  '-DTABLE_H="actiontab.h"' -g -O2 -c -o gen_actiontabs_h-gen_tables.o `test -f 'gen_tables.c' || echo './'`gen_tables.c
  gen_tables.c:28:10: fatal error: 'linux/net.h' file not found
  #include <linux/net.h>
           ^~~~~~~~~~~~~
  1 error generated.
  make[2]: *** [Makefile:903: gen_actiontabs_h-gen_tables.o] Error 1
  make[2]: Leaving directory '/private/var/folders/lg/gsg812dx2llcqvrxfchsngn80000gp/T/nix-build-audit-2.8.4-x86_64-linux-gnu.drv-0/audit-2.8.4/lib'
  make[1]: *** [Makefile:467: all-recursive] Error 1
  make[1]: Leaving directory '/private/var/folders/lg/gsg812dx2llcqvrxfchsngn80000gp/T/nix-build-audit-2.8.4-x86_64-linux-gnu.drv-0/audit-2.8.4'
  make: *** [Makefile:399: all] Error 2
```
