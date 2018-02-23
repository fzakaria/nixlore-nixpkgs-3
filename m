From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] softether module: fix dataDir option
Date: Fri, 23 Feb 2018 08:43:32 +0000
Message-ID: <35343.c367945839@nixpkgs.nixlore.dev>
In-Reply-To: <35343@nixpkgs.nixlore.dev>
References: <35343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35343#issuecomment-367945839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35343&attempt_id=fb479d8e-52a4-421e-b99f-819a2a09f82f)

Partial log (click to expand)
```
The Makefile is generated. Run 'make' to build SoftEther VPN.
no configure script, doing nothing
building
installing
install flags: install
gcc -DNDEBUG -DVPN_SPEED -DUNIX -DUNIX_LINUX -DCPU_64 -D_REENTRANT -DREENTRANT -D_THREAD_SAFE -D_THREADSAFE -DTHREAD_SAFE -DTHREADSAFE -D_FILE_OFFSET_BITS=64 -I./src/ -I./src/Cedar/ -I./src/Mayaqua/ -O2 -fsigned-char -m64 -c src/Mayaqua/Cfg.c -o tmp/objs/Mayaqua/Cfg.o
gcc: error: unrecognized command line option '-m64'
make: *** [Makefile:74: tmp/objs/Mayaqua/Cfg.o] Error 1
builder for '/nix/store/smkwbpj91p4143gvg763dvn45n15sa0f-softether-4.25.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/smkwbpj91p4143gvg763dvn45n15sa0f-softether-4.25.drv' failed
```
