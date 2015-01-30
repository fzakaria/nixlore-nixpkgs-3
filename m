From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update EFL and Enlightenment
Date: Fri, 30 Jan 2015 14:31:44 +0000
Message-ID: <6003.c72209289@nixpkgs.nixlore.dev>
In-Reply-To: <6003@nixpkgs.nixlore.dev>
References: <6003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6003#issuecomment-72209289
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool. But not enough, if I’m not mistaken. Following instructions from http://docs.enlightenment.org/auto/elementary/group__Start.html yields an error when running `make`:

```
cc -DHAVE_CONFIG_H -I. -I.   -I/nix/store/xyiiynmkbf8v0mlcccsc13zzkzmrqdhg-elementary-1.12.3/include/elementary-1  -g -O2 -MT myapp-main.o -MD -MP -MF .deps/myapp-main.Tpo -c -o myapp-main.o `test -f 'main.c' || echo './'`main.c
In file included from main.c:1:0:
/nix/store/xyiiynmkbf8v0mlcccsc13zzkzmrqdhg-elementary-1.12.3/include/elementary-1/Elementary.h:66:24: fatal error: Efl_Config.h: No such file or directory
 #include "Efl_Config.h"
```
