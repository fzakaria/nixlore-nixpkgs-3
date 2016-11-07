From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Mon, 07 Nov 2016 15:27:55 +0000
Message-ID: <16540.c258866202@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#issuecomment-258866202
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Have you seen this header error at all?
```
In file included from /private/var/folders/l4/v2k_52x55r3_bf4cty3g4bg00000gn/T/nix-build-adv_cmds.drv-14/adv_cmds-163/pkill/pkill.c:68:
/nix/store/rga593w2xn76psfmqpr9xjqrzdk7r1x4-Libsystem-osx-10.9.5/include/os/assumes.h:36:10: fatal error: '_simple.h' file not found
#include <_simple.h>
         ^
1 error generated.
```
It looks like we need the _simple.h header file?

**UPDATE**: _simple.h exists in headers but os/base_private.h is also needed for "assumes.h" to work. That doesn't look available anywhere.

Disabling pkill for now.
