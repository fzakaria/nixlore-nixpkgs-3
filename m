From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_6: fix sanitizers under libstdc++
Date: Tue, 29 May 2018 22:32:19 +0000
Message-ID: <41065.c392969219@nixpkgs.nixlore.dev>
In-Reply-To: <41065@nixpkgs.nixlore.dev>
References: <41065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41065#issuecomment-392969219
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the cc-wrapper test
```
checking whether compiler uses NIX_CFLAGS_COMPILE... ok
checking whether compiler uses NIX_LDFLAGS... ok
In file included from <built-in>:340:
<command line>:1:9: warning: '_FORTIFY_SOURCE' macro redefined [-Wmacro-redefined]
#define _FORTIFY_SOURCE 2
        ^
<built-in>:328:9: note: previous definition is here
#define _FORTIFY_SOURCE 0
        ^
/nix/store/3c3vrabg4yy87y4qx8zsy5x2vdg132j5-sanitizers.c:1:10: fatal error: 'sanitizer/asan_interface.h' file not found
#include <sanitizer/asan_interface.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 warning and 1 error generated.
builder for '/nix/store/g5m71w28lj8sri93ad7pd8zyia161azm-cc-wrapper-test.drv' failed with exit code 1
```
