From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inetutils: use platforms.unix per feedback that works w/Darwin too.
Date: Tue, 01 May 2018 00:47:13 +0000
Message-ID: <39782.c385571163@nixpkgs.nixlore.dev>
In-Reply-To: <39782@nixpkgs.nixlore.dev>
References: <39782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39782#issuecomment-385571163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39782&attempt_id=5be7b0b1-cbf6-4b52-82ea-9dc55bf9774b)

Attempted: inetutils

Partial log (click to expand)
```
void    logwtmp(const char *, const char *, const char *) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_5,__IPHONE_2_0,__IPHONE_2_0);
        ^
3 warnings and 9 errors generated.
make[2]: *** [Makefile:1695: rlogind.o] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-inetutils-1.9.4.drv-0/inetutils-1.9.4/src'
make[1]: *** [Makefile:1491: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-inetutils-1.9.4.drv-0/inetutils-1.9.4'
make: *** [Makefile:1428: all] Error 2
builder for '/nix/store/d344gr9kiwnajv99x79wwna01qsim315-inetutils-1.9.4.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/d344gr9kiwnajv99x79wwna01qsim315-inetutils-1.9.4.drv' failed
```
