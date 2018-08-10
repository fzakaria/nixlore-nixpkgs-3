From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mruby: init at 1.4.1
Date: Fri, 10 Aug 2018 21:56:31 +0000
Message-ID: <44840.c412216991@nixpkgs.nixlore.dev>
In-Reply-To: <44840@nixpkgs.nixlore.dev>
References: <44840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44840#issuecomment-412216991
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44840&attempt_id=d6faf89f-2381-4ff5-b885-c645c74837c6)

Attempted: mruby

Partial log (click to expand)
```
/build/source/src/fmt_fp.c:245: undefined reference to `__addtf3'
/build/source/src/fmt_fp.c:245: undefined reference to `__netf2'
/build/source/build/host/lib/libmruby_core.a(fmt_fp.o): In function `fmt_core':
/build/source/src/fmt_fp.c:356: undefined reference to `__extenddftf2'
rake aborted!
Command Failed: [ld  -o "/build/source/build/host/bin/mrbc" "/build/source/build/host/mrbgems/mruby-bin-mrbc/tools/mrbc/mrbc.o" "/build/source/build/host/lib/libmruby_core.a"  -lm ]

make: *** [Makefile:8: all] Error 1
builder for '/nix/store/hckpcliac10p2bnp9fdkzlax2540i0g1-mruby-1.4.1.drv' failed with exit code 2
error: build of '/nix/store/hckpcliac10p2bnp9fdkzlax2540i0g1-mruby-1.4.1.drv' failed
```
