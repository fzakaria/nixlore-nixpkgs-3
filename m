From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Desmume: fix gcc6
Date: Tue, 29 Aug 2017 07:05:29 +0000
Message-ID: <28667.c325574279@nixpkgs.nixlore.dev>
In-Reply-To: <28667@nixpkgs.nixlore.dev>
References: <28667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28667#issuecomment-325574279
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following build error on nixpkgs master:
```
In file included from armcpu.cpp:32:0:
MMU_timing.h: In instantiation of 'class CacheController<13, 2, 5>':
MMU_timing.h:253:26:   required from here
MMU_timing.h:158:28: error: left operand of shift expression '(-1 << 11)' is negative [-fpermissive]
  enum { TAGMASK = (u32)(~0 << TAGSHIFT) };
                        ~~~~^~~~~~~~~~~~
MMU_timing.h:158:7: error: enumerator value for 'TAGMASK' is not an integer constant
  enum { TAGMASK = (u32)(~0 << TAGSHIFT) };
       ^
MMU_timing.h:159:61: error: left operand of shift expression '(-1 << 5)' is negative [-fpermissive]
  enum { BLOCKMASK = ((u32)~0 >> (32 - TAGSHIFT)) & (u32)(~0 << BLOCKSIZESHIFT) };
                                                         ~~~~^~~~~~~~~~~~~~~~~~
MMU_timing.h:159:7: error: enumerator value for 'BLOCKMASK' is not an integer constant
  enum { BLOCKMASK = ((u32)~0 >> (32 - TAGSHIFT)) & (u32)(~0 << BLOCKSIZESHIFT) };
       ^
MMU_timing.h: In instantiation of 'class CacheController<12, 2, 5>':
MMU_timing.h:254:26:   required from here
MMU_timing.h:158:28: error: left operand of shift expression '(-1 << 10)' is negative [-fpermissive]
  enum { TAGMASK = (u32)(~0 << TAGSHIFT) };
                        ~~~~^~~~~~~~~~~~
MMU_timing.h:158:7: error: enumerator value for 'TAGMASK' is not an integer constant
  enum { TAGMASK = (u32)(~0 << TAGSHIFT) };
       ^
MMU_timing.h:159:61: error: left operand of shift expression '(-1 << 5)' is negative [-fpermissive]
  enum { BLOCKMASK = ((u32)~0 >> (32 - TAGSHIFT)) & (u32)(~0 << BLOCKSIZESHIFT) };
                                                         ~~~~^~~~~~~~~~~~~~~~~~
MMU_timing.h:159:7: error: enumerator value for 'BLOCKMASK' is not an integer constant
  enum { BLOCKMASK = ((u32)~0 >> (32 - TAGSHIFT)) & (u32)(~0 << BLOCKSIZESHIFT) };
       ^
make[2]: *** [Makefile:1205: armcpu.o] Error 1
make[2]: Leaving directory '/tmp/nix-build-desmume-0.9.11.drv-0/desmume-0.9.11/src'
make[1]: *** [Makefile:1222: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-desmume-0.9.11.drv-0/desmume-0.9.11/src'
make: *** [Makefile:350: all-recursive] Error 1
builder for ‘/nix/store/vwsp68cpgfyfyn576pyqmbcc9w9cdcp7-desmume-0.9.11.drv’ failed with exit code 2
error: build of ‘/nix/store/vwsp68cpgfyfyn576pyqmbcc9w9cdcp7-desmume-0.9.11.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
The invocation of "nix-shell --keep-going -j4 --option build-use-sandbox true -p desmume" failed
```
