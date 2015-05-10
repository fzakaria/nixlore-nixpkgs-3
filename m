From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine: build wineStaging with 64bit support
Date: Sun, 10 May 2015 20:16:51 +0000
Message-ID: <7798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7798
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that wine has been enabled for 64bit support, wineStaging is still 32bit only.
I have attempted to enable it for 64bit here: https://github.com/bendlas/nixpkgs/commit/87ca35b1ebcfd58aee019693d3de11f21ff3d22b

Unfortunately, (at least) the 32/64 bit build fails with a build error:

```
In file included from /tmp/nix-build-wineWow-1.7.42-staging.drv-0/wine-1.7.42/server/async.c:32:0:
/tmp/nix-build-wineWow-1.7.42-staging.drv-0/wine-1.7.42/server/file.h:147:1: error: unknown type name 'shmglobal_t'
 extern shmglobal_t *shmglobal;
 ^
In file included from /tmp/nix-build-wineWow-1.7.42-staging.drv-0/wine-1.7.42/server/request.h:26:0,
                 from /tmp/nix-build-wineWow-1.7.42-staging.drv-0/wine-1.7.42/server/async.c:33:
/tmp/nix-build-wineWow-1.7.42-staging.drv-0/wine-1.7.42/server/thread.h:91:5: error: unknown type name 'shmlocal_t'
     shmlocal_t            *shm;           /* thread local shared memory pointer */
     ^
Makefile:218: recipe for target 'async.o' failed
make[1]: *** [async.o] Error 1
make[1]: Leaving directory '/tmp/nix-build-wineWow-1.7.42-staging.drv-0/wine64/server'
```

@abbradar you packaged wine-staging, do you have a clue what's going on?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7798
