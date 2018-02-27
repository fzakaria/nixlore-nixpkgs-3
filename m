From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mg: 20170828 -> 20171014
Date: Tue, 27 Feb 2018 15:10:25 +0000
Message-ID: <35865.c368909840@nixpkgs.nixlore.dev>
In-Reply-To: <35865@nixpkgs.nixlore.dev>
References: <35865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35865#issuecomment-368909840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35865&attempt_id=478eae8d-762b-46bc-b032-de9bedbc3a1e)

Partial log (click to expand)
```
fileio.c:275:20: error: no member named 'st_mtim' in 'struct stat'
        new_times[1] = sb.st_mtim;
                       ~~ ^
fileio.c:276:2: warning: implicit declaration of function 'futimens' is invalid in C99 [-Wimplicit-function-declaration]
        futimens(to, new_times);
        ^
1 warning and 2 errors generated.
make: *** [GNUmakefile:63: fileio.o] Error 1
builder for '/nix/store/5ndfy1n3pp5p4a8lcmy7vdsa5myfy6s0-mg-20171014.drv' failed with exit code 2
error: build of '/nix/store/5ndfy1n3pp5p4a8lcmy7vdsa5myfy6s0-mg-20171014.drv' failed
```
