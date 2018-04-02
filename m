From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.opencflite: fix build
Date: Mon, 02 Apr 2018 22:31:04 +0000
Message-ID: <38329.c378067067@nixpkgs.nixlore.dev>
In-Reply-To: <38329@nixpkgs.nixlore.dev>
References: <38329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38329#issuecomment-378067067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38329&attempt_id=99c9d12d-1745-48a7-94ca-5d3f8e08af8c)

Attempted: darwin.opencflite

Partial log (click to expand)
```
 ^
CFRunLoop.c: In function '__CFRunLoopIsSleeping':
CFRunLoop.c:441:1: warning: control reaches end of non-void function [-Wreturn-type]
 }
 ^
make[1]: *** [Makefile:1821: libCoreFoundation_debug_la-CFRunLoop.lo] Error 1
make[1]: Leaving directory '/build/opencflite-476.19.0'
make: *** [Makefile:2541: all-recursive] Error 1
builder for '/nix/store/6847lf5ilyr6bnnnbjc3am9xndvhjy32-opencflite-476.19.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/6847lf5ilyr6bnnnbjc3am9xndvhjy32-opencflite-476.19.0.drv' failed
```
