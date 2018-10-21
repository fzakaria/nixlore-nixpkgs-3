From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corosync: update RDMA support to rdma-core
Date: Sun, 21 Oct 2018 21:15:05 +0000
Message-ID: <48797.c431704607@nixpkgs.nixlore.dev>
In-Reply-To: <48797@nixpkgs.nixlore.dev>
References: <48797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48797#issuecomment-431704607
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48797&attempt_id=c5bc58e1-b97b-4e9c-8cf4-9217cdcedcf2)

Attempted: corosync

Partial log (click to expand)
```
/nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/ld: cannot find -lrdmacm
/nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/ld: cannot find -libverbs
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:447: libtotem_pg.la] Error 1
make[2]: Leaving directory '/build/corosync-2.4.3/exec'
make[1]: *** [Makefile:458: all-recursive] Error 1
make[1]: Leaving directory '/build/corosync-2.4.3'
make: *** [Makefile:365: all] Error 2
builder for '/nix/store/75r95fpqrzgx0hqmdv80d7z5yg0m512i-corosync-2.4.3.drv' failed with exit code 2
error: build of '/nix/store/75r95fpqrzgx0hqmdv80d7z5yg0m512i-corosync-2.4.3.drv' failed
```
