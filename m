From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordgrinder: init at 0.6
Date: Thu, 21 Sep 2017 07:56:44 +0000
Message-ID: <20607.c331081498@nixpkgs.nixlore.dev>
In-Reply-To: <20607@nixpkgs.nixlore.dev>
References: <20607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20607#issuecomment-331081498
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After watching Bryan Lunduke talk about wordgrinder, I really want this to happen here.

And I guess I'm almost there, it just does not find Xft:
```
[...]
CC .obj/lj_n/release-x11/src/c/lua.o
CC .obj/lj_n/release-x11/src/c/word.o
CC .obj/lj_n/release-x11/src/c/screen.o
CC .obj/lj_n/release-x11/.obj/lj_n/luascripts.o
CC .obj/lj_n/release-x11/src/c/arch/unix/x11/x11.o
In file included from src/c/arch/unix/x11/x11.c:13:0:
src/c/arch/unix/x11/x11.h:10:21: fatal error: Xft/Xft.h: No such file or directory
 #include <Xft/Xft.h>
                     ^
compilation terminated.
make: *** [Makefile:360: .obj/lj_n/release-x11/src/c/arch/unix/x11/x11.o] Error 1
builder for ‘/nix/store/gwc952k40qb9w4jhrb0vgwixp6pfj18m-wordgrinder-2017-04-18.drv’ failed with exit code 2
error: build of ‘/nix/store/gwc952k40qb9w4jhrb0vgwixp6pfj18m-wordgrinder-2017-04-18.drv’ failed

```
