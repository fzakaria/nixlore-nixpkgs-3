From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mruby: init at 1.4.1
Date: Thu, 09 Aug 2018 21:21:29 +0000
Message-ID: <44840.c411901573@nixpkgs.nixlore.dev>
In-Reply-To: <44840@nixpkgs.nixlore.dev>
References: <44840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44840#issuecomment-411901573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44840&attempt_id=ec63f777-872a-4619-8d72-97ee33aab2e6)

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
builder for '/nix/store/bvjdpisnbjdnhjgvjqkcx0w021wp81wf-mruby-1.4.1.drv' failed with exit code 2
error: build of '/nix/store/bvjdpisnbjdnhjgvjqkcx0w021wp81wf-mruby-1.4.1.drv' failed
```
