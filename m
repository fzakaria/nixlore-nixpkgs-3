From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jgmenu: 0.8 -> 0.8.2
Date: Tue, 27 Feb 2018 03:33:58 +0000
Message-ID: <35733.c368736154@nixpkgs.nixlore.dev>
In-Reply-To: <35733@nixpkgs.nixlore.dev>
References: <35733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35733#issuecomment-368736154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35733&attempt_id=5a9c7267-b631-4a4a-86e5-e600281eb459)

Partial log (click to expand)
```
        struct itimerspec ts;
               ^
jgmenu.c:1705:6: warning: implicit declaration of function 'timer_settime' [-Wimplicit-function-declaration]
        if (timer_settime(tmr_mouseover, 0, &ts, NULL) == -1)
            ^
jgmenu.c:1705:6: warning: this function declaration is not a prototype [-Wstrict-prototypes]
7 warnings and 7 errors generated.
make: *** [Makefile:61: jgmenu.o] Error 1
builder for '/nix/store/4szasiys905yjsrbairqdkrrsmkashxv-jgmenu-0.8.2.drv' failed with exit code 2
error: build of '/nix/store/4szasiys905yjsrbairqdkrrsmkashxv-jgmenu-0.8.2.drv' failed
```
