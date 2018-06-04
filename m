From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 18.03/haproxy 1.8.9
Date: Mon, 04 Jun 2018 20:24:39 +0000
Message-ID: <41465.c394486828@nixpkgs.nixlore.dev>
In-Reply-To: <41465@nixpkgs.nixlore.dev>
References: <41465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41465#issuecomment-394486828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41465&attempt_id=df86228a-18ca-46ba-887d-6e051d0862d3)

Attempted: haproxy

Partial log (click to expand)
```
include/proto/fd.h:154:31: error: use of undeclared identifier 'all_threads_mask'
        if ((fdtab[fd].update_mask & all_threads_mask) == 0) {
                                     ^
src/ev_poll.c:115:30: error: use of undeclared identifier 'all_threads_mask'
                        fdtab[fd].update_mask &= ~all_threads_mask;
                                                  ^
2 errors generated.
make: *** [Makefile:909: src/ev_poll.o] Error 1
builder for '/nix/store/1clnnsa5ybm1j089hfdgdgd65kkh5d4p-haproxy-1.8.9.drv' failed with exit code 2
error: build of '/nix/store/1clnnsa5ybm1j089hfdgdgd65kkh5d4p-haproxy-1.8.9.drv' failed
```
