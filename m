From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.21.0 -> 0.21.2
Date: Fri, 05 Jan 2018 23:10:03 +0000
Message-ID: <33471.r87047948@nixpkgs.nixlore.dev>
In-Reply-To: <33471@nixpkgs.nixlore.dev>
References: <33471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33471#pullrequestreview-87047948
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux
```
src/libponyrt/mem/pool.c:117:3: error: braces around scalar initializer [-Werror]
src/libponyrt/mem/pool.c:117:3: note: (near initialization for 'pool_global[15].central')
src/libponyrt/mem/pool.c:117:79: error: excess elements in scalar initializer [-Werror]
   {POOL_MIN << 15, THREAD_MAX_BEFORE_SHARE(POOL_MAX, POOL_MIN << 15), {{NULL, 0}}},
                                                                               ^
src/libponyrt/mem/pool.c:117:79: note: (near initialization for 'pool_global[15].central')
cc1: all warnings being treated as errors
make: *** [Makefile:783: build/release/obj/libponyrt/mem/pool.o] Error 1
builder for '/nix/store/mqfqdifin4lma86ydyricgad86j8dm9l-ponyc-0.21.2.drv' failed with exit code 2
error: build of '/nix/store/mqfqdifin4lma86ydyricgad86j8dm9l-ponyc-0.21.2.drv' failed
```
