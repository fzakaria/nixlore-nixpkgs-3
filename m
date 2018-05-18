From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbps: init at 0.52
Date: Fri, 18 May 2018 17:54:51 +0000
Message-ID: <40730.c390284212@nixpkgs.nixlore.dev>
In-Reply-To: <40730@nixpkgs.nixlore.dev>
References: <40730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40730#issuecomment-390284212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40730&attempt_id=810b7215-fc45-468f-87cf-0f02f5afe0b0)

Attempted: xbps

Partial log (click to expand)
```
package_unpack.c:425:8: error: implicit declaration of function 'utimensat' is invalid in C99 [-Werror,-Wimplicit-function-declaration]
                        if (utimensat(AT_FDCWD, entry_pname, ts,
                            ^
5 errors generated.
make[1]: *** [Makefile:72: package_unpack.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: Leaving directory '/private/tmp/nix-build-xbps-0.52.drv-0/source/lib'
make: *** [Makefile:15: all] Error 1
builder for '/nix/store/g2zhz73c1dslrpgnh9lmgwsrin9qzm55-xbps-0.52.drv' failed with exit code 2
error: build of '/nix/store/g2zhz73c1dslrpgnh9lmgwsrin9qzm55-xbps-0.52.drv' failed
```
