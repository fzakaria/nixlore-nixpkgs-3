From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Wed, 22 Aug 2018 03:16:39 +0000
Message-ID: <45432.c414895666@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-414895666
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for carrying the torch on this one @xeji!  

I'm having some issues compiling `texlive.bin`, though.  Are you building with the sandboxes?

```
In file included from ../../../texk/web2c/luatexdir/luasocket/src/auxiliar.c:8:0:
../../../texk/web2c/luatexdir/luasocket/src/auxiliar.h:32:10: fatal error: lua.h: No such file or directory
 #include "lua.h"
          ^~~~~~~
compilation terminated.
make[2]: *** [Makefile:7258: luatexdir/luasocket/src/liblua53socket_a-auxiliar.o] Error 1
make[2]: Leaving directory '/build/texlive-20180414-source/WorkDir/texk/web2c'
```

IIRC this one isn't too big for the bot to build (plus everyone should be asleep now anyways).  Let's see:

@GrahamcOfBorg build texlive.bin

EDIT: Hmm, I guess it's just something on my computer then . . .
