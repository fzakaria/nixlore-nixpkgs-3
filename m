From: "kc1212" <kc1212@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNUnet failed to build
Date: Mon, 25 Apr 2016 10:34:16 +0000
Message-ID: <14969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14969
X-GitHub-Login: kc1212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Not sure if this is known, but I'm seeing the following error when trying to do `nix-env -i gnunet`.

```
...
  CCLD     perf-regex
  CC       gnunet-regex-profiler.o
  CCLD     gnunet-regex-profiler
/nix/store/4bqj6wzfq81lhqysh224lqbsi533cyin-binutils-2.26-dev/bin/ld: warning: libz.so.1, needed by ../../src/testbed/.libs/libgnunettestbed.so, not found (try using -rpath or -rpath-link)
../../src/testbed/.libs/libgnunettestbed.so: undefined reference to `uncompress'
../../src/testbed/.libs/libgnunettestbed.so: undefined reference to `compressBound'
../../src/testbed/.libs/libgnunettestbed.so: undefined reference to `compress2'
collect2: error: ld returned 1 exit status
Makefile:1110: recipe for target 'gnunet-regex-profiler' failed
make[3]: *** [gnunet-regex-profiler] Error 1
make[3]: Leaving directory '/tmp/nix-build-gnunet-0.10.1.drv-0/gnunet-0.10.1/src/regex'
Makefile:505: recipe for target 'all-recursive' failed
make[2]: *** [all-recursive] Error 1
make[2]: Leaving directory '/tmp/nix-build-gnunet-0.10.1.drv-0/gnunet-0.10.1/src'
Makefile:562: recipe for target 'all-recursive' failed
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-gnunet-0.10.1.drv-0/gnunet-0.10.1'
Makefile:451: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/5vz54n35hk58s8rk2v8ba1sv70f3z77g-gnunet-0.10.1.drv’ failed with exit code 2
error: build of ‘/nix/store/5vz54n35hk58s8rk2v8ba1sv70f3z77g-gnunet-0.10.1.drv’ failed
```
## Technical details
- System: Fedora 23
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre81657.9445bb2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14969
