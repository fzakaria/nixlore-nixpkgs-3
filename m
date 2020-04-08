From: "TimKlampe" <TimKlampe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS fails to build with latest Kernel on NixOS unstable
Date: Wed, 08 Apr 2020 09:34:15 +0000
Message-ID: <84704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84704
X-GitHub-Login: TimKlampe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am running NixOS unstable on an encrypted ZFS root, upgrading the system fails with the error message that the builder for the latest zfs-kernel package failed.  
Currently I am running linux-5.5.13 with zfs-kernel-0.8.3-5.5.13, the upgrade pulls in linux-5.6.2 with zfs-kernel-0.8.3-5.6.2.  

**Expected behavior**
I would have expected an successful system upgrade.

**Additional context**
I am sorry if I am overseeing something here, I am quite new to NixOS and I haven't seen this issue open somewhere else. If I forgot some information please tell me then I will update this. 

**Error Message**
This is the error message I am seeing:

```
In file included from /build/source/include/spl/sys/condvar.h:33,
                 from /build/source/include/sys/zfs_context.h:38,
                 from /build/source/include/sys/lua/lua.h:13,
                 from /build/source/module/lua/lctype.h:11,
                 from /build/source/module/lua/lctype.c:11:
/build/source/include/spl/sys/time.h:88:15: error: unknown type name 'time_t'
   88 | static inline time_t
      |               ^~~~~~
/build/source/include/spl/sys/time.h: In function 'gethrtime':
/build/source/include/spl/sys/time.h:108:18: error: storage size of 'ts' isn't known
  108 |  struct timespec ts;
      |                  ^~
/build/source/include/spl/sys/time.h:109:2: error: implicit declaration of function 'getrawmonotonic' [-Werror=implicit-function-declaration]
  109 |  getrawmonotonic(&ts);
      |  ^~~~~~~~~~~~~~~
/build/source/include/spl/sys/time.h:108:18: warning: unused variable 'ts' [-Wunused-variable]
  108 |  struct timespec ts;
      |                  ^~
/build/source/include/spl/sys/time.h:109:2: error: implicit declaration of function 'getrawmonotonic' [-Werror=implicit-function-declaration]
  109 |  getrawmonotonic(&ts);
      |  ^~~~~~~~~~~~~~~
/build/source/include/spl/sys/time.h:108:18: warning: unused variable 'ts' [-Wunused-variable]
  108 |  struct timespec ts;
      |                  ^~
cc1: some warnings being treated as errors
make[6]: *** [/nix/store/6mhxg6wwpi7rzx7f3qdiq3gn18a55yxa-linux-5.6.2-dev/lib/modules/5.6.2/source/scripts/Makefile.build:268: /build/source/module/lua/ldebug.o] Error 1
cc1: some warnings being treated as errors
cc1: some warnings being treated as errors
make[6]: *** [/nix/store/6mhxg6wwpi7rzx7f3qdiq3gn18a55yxa-linux-5.6.2-dev/lib/modules/5.6.2/source/scripts/Makefile.build:268: /build/source/module/lua/lcorolib.o] Error 1
make[6]: *** [/nix/store/6mhxg6wwpi7rzx7f3qdiq3gn18a55yxa-linux-5.6.2-dev/lib/modules/5.6.2/source/scripts/Makefile.build:268: /build/source/module/lua/lctype.o] Error 1
In file included from /build/source/include/spl/sys/condvar.h:33,
                 from /build/source/include/sys/zfs_context.h:38,
                 from /build/source/include/sys/lua/lua.h:13,
                 from /build/source/module/lua/ldo.c:12:
/build/source/include/spl/sys/time.h:88:15: error: unknown type name 'time_t'
   88 | static inline time_t
      |               ^~~~~~
/build/source/include/spl/sys/time.h: In function 'gethrtime':
/build/source/include/spl/sys/time.h:108:18: error: storage size of 'ts' isn't known
  108 |  struct timespec ts;
      |                  ^~
/build/source/include/spl/sys/time.h:109:2: error: implicit declaration of function 'getrawmonotonic' [-Werror=implicit-function-declaration]
  109 |  getrawmonotonic(&ts);
      |  ^~~~~~~~~~~~~~~
/build/source/include/spl/sys/time.h:108:18: warning: unused variable 'ts' [-Wunused-variable]
  108 |  struct timespec ts;
      |                  ^~
cc1: some warnings being treated as errors
make[6]: *** [/nix/store/6mhxg6wwpi7rzx7f3qdiq3gn18a55yxa-linux-5.6.2-dev/lib/modules/5.6.2/source/scripts/Makefile.build:268: /build/source/module/lua/ldo.o] Error 1
make[5]: *** [/nix/store/6mhxg6wwpi7rzx7f3qdiq3gn18a55yxa-linux-5.6.2-dev/lib/modules/5.6.2/source/scripts/Makefile.build:505: /build/source/module/lua] Error 2
make[4]: *** [/nix/store/6mhxg6wwpi7rzx7f3qdiq3gn18a55yxa-linux-5.6.2-dev/lib/modules/5.6.2/source/Makefile:1683: /build/source/module] Error 2
make[3]: *** [/nix/store/6mhxg6wwpi7rzx7f3qdiq3gn18a55yxa-linux-5.6.2-dev/lib/modules/5.6.2/source/Makefile:180: sub-make] Error 2
make[3]: Leaving directory '/nix/store/6mhxg6wwpi7rzx7f3qdiq3gn18a55yxa-linux-5.6.2-dev/lib/modules/5.6.2/build'
make[2]: *** [Makefile:30: modules] Error 2
make[2]: Leaving directory '/build/source/module'
make[1]: *** [Makefile:839: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:708: all] Error 2
builder for '/nix/store/v93dbkws4x9b952x9qv6n23dc2pcc436-zfs-kernel-0.8.3-5.6.2.drv' failed with exit code 2
cannot build derivation '/nix/store/r749p1qabkk5bdkkis0s12nxdhp2ag59-kernel-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wgx3n9506ncf2wm7kspqy0iv71iagk0s-linux-5.6.2-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a32np42pgid39n8r9mqck2sy38fkd83p-nixos-system-Desktop-20.09pre220217.39247f8d04c.drv': 1 dependencies couldn't be built
error: build of '/nix/store/a32np42pgid39n8r9mqck2sy38fkd83p-nixos-system-Desktop-20.09pre220217.39247f8d04c.drv' failed
```

**Metadata**
```
❯ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/qr6dpv0wl37p00rdj5pijn1mkz0wfkwd-bash-interactive-4.4-p23-dev
copying path '/nix/store/qr6dpv0wl37p00rdj5pijn1mkz0wfkwd-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.13, NixOS, 20.09pre218613.ae6bdcc5358 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre220217.39247f8d04c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84704
