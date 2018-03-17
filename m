From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspino: fix build
Date: Sat, 17 Mar 2018 12:05:17 +0000
Message-ID: <36933.c373915145@nixpkgs.nixlore.dev>
In-Reply-To: <36933@nixpkgs.nixlore.dev>
References: <36933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36933#issuecomment-373915145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36933&attempt_id=eca5af65-1e97-4bab-a507-1e97312053ea)

Attempted: aspino

Partial log (click to expand)
```
src/main.cc:42:59: error: '_FPU_DOUBLE' was not declared in this scope
     _FPU_GETCW(oldcw); newcw = (oldcw & ~_FPU_EXTENDED) | _FPU_DOUBLE; _FPU_SETCW(newcw);
                                                           ^~~~~~~~~~~
src/main.cc:42:59: note: suggested alternative: '_GNU_SOURCE'
     _FPU_GETCW(oldcw); newcw = (oldcw & ~_FPU_EXTENDED) | _FPU_DOUBLE; _FPU_SETCW(newcw);
                                                           ^~~~~~~~~~~
                                                           _GNU_SOURCE
make: *** [Makefile:58: build/release/main.o] Error 1
builder for '/nix/store/anhs26af95zwaajinxi9197by4mffvy8-aspino-unstable-2017-03-09.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/anhs26af95zwaajinxi9197by4mffvy8-aspino-unstable-2017-03-09.drv' failed
```
