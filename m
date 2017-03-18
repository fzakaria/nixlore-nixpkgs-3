From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meh: init at 0.3
Date: Sat, 18 Mar 2017 23:59:51 +0000
Message-ID: <24027.c287584017@nixpkgs.nixlore.dev>
In-Reply-To: <24027@nixpkgs.nixlore.dev>
References: <24027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24027#issuecomment-287584017
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this on darwin

```
clang -O3 -DNDEBUG -MMD -MP -MT "src/gif.d" -c -o src/gif.o src/gif.c
clang -O3 -DNDEBUG -MMD -MP -MT "src/netpbm.d" -c -o src/netpbm.o src/netpbm.c
In file included from src/netpbm.c:6:
src/meh.h:50:15: error: unknown type name 'fd_set'
int setup_fds(fd_set *fds);
              ^
src/meh.h:51:17: error: unknown type name 'fd_set'
int process_fds(fd_set *fds);
                ^
2 errors generated.
make: *** [Makefile:34: src/netpbm.o] Error 1
```
