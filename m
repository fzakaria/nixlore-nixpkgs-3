From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 1.8.4 -> 1.8.5
Date: Wed, 28 Mar 2018 13:35:44 +0000
Message-ID: <37998.c376888842@nixpkgs.nixlore.dev>
In-Reply-To: <37998@nixpkgs.nixlore.dev>
References: <37998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37998#issuecomment-376888842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37998&attempt_id=9356e1e3-8741-4771-a2a0-82881d681112)

Attempted: haproxy

Partial log (click to expand)
```
Undefined symbols for architecture x86_64:
  "_thread_want_sync", referenced from:
      _process_srv_queue in queue.o
      _pendconn_redistribute in queue.o
      _pendconn_grab_from_px in queue.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:900: haproxy] Error 1
builder for '/nix/store/03mc28wv69d31wfr1p59sfr015iwvmi0-haproxy-1.8.5.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/03mc28wv69d31wfr1p59sfr015iwvmi0-haproxy-1.8.5.drv' failed
```
