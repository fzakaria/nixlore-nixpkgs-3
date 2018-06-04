From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Haproxy 1.8.9
Date: Mon, 04 Jun 2018 21:13:14 +0000
Message-ID: <41466.c394501419@nixpkgs.nixlore.dev>
In-Reply-To: <41466@nixpkgs.nixlore.dev>
References: <41466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41466#issuecomment-394501419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41466&attempt_id=3fd36c8e-c8ed-46ad-acee-2cb3268f6014)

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
builder for '/nix/store/xd7a0f7czj4niasxf32nh99qxmblz2ik-haproxy-1.8.9.drv' failed with exit code 2
error: build of '/nix/store/xd7a0f7czj4niasxf32nh99qxmblz2ik-haproxy-1.8.9.drv' failed
```
