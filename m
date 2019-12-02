From: "cresh" <cresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nano 4.6 fails to build on macOS
Date: Mon, 02 Dec 2019 17:00:02 +0000
Message-ID: <74840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74840
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nano fails to build:

~~~
clang -DHAVE_CONFIG_H -I. -I..  -DLOCALEDIR=\"/nix/store/x9a0w6f62vj6xx4ip6mhnpzbyixcdxhn-nano-4.6/share/locale\" -DSYSCONFDIR=\"/etc\" -I../lib -I../lib   -g -O2 -Wall -c -o nano.o nano.c
text.c:2529:33: error: no member named 'st_mtim' in 'struct stat'
        timestamp_sec = (long)fileinfo.st_mtim.tv_sec;
                              ~~~~~~~~ ^
text.c:2530:34: error: no member named 'st_mtim' in 'struct stat'
        timestamp_nsec = (long)fileinfo.st_mtim.tv_nsec;
                               ~~~~~~~~ ^
text.c:2570:21: error: no member named 'st_mtim' in 'struct stat'
        if ((long)fileinfo.st_mtim.tv_sec == timestamp_sec &&
                  ~~~~~~~~ ^
text.c:2571:20: error: no member named 'st_mtim' in 'struct stat'
                                (long)fileinfo.st_mtim.tv_nsec == timestamp_nsec) {
                                      ~~~~~~~~ ^
4 errors generated.
make[2]: *** [Makefile:1618: text.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/private/tmp/nix-build-nano-4.6.drv-0/nano-4.6/src'
make[1]: *** [Makefile:1577: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-nano-4.6.drv-0/nano-4.6'
make: *** [Makefile:1516: all] Error 2
builder for '/nix/store/x9vh1424xcx71bpiz4b86klij1yg3qi7-nano-4.6.drv' failed with exit code 2
~~~

**To Reproduce**
Steps to reproduce the behavior:
1. Use macOS
2. Update to `master`
3. `nix-env -i nano`

**Expected behavior**
Build nano.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.0.0, macOS 10.15.1`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(crestani): `"nixpkgs-19.03pre153206.f753852e11d"`
 - nixpkgs: `/Users/crestani/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74840
