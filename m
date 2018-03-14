From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcm: init at 201710
Date: Wed, 14 Mar 2018 20:17:26 +0000
Message-ID: <36928.c373160203@nixpkgs.nixlore.dev>
In-Reply-To: <36928@nixpkgs.nixlore.dev>
References: <36928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36928#issuecomment-373160203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36928&attempt_id=9c9f24ca-a33f-4704-8e53-d6973e57cbe9)

Attempted: pcm

Partial log (click to expand)
```
In file included from cpucounters.cpp:32:0:
cpucounters.h: In member function 'uint64 PCM::getTickCountRDTSCP(uint64)':
cpucounters.h:1542:62: error: unknown register name '%rdx' in 'asm'
            "=r" (high), "=r" (low) :: "%rax", "%rcx", "%rdx");
                                                              ^
cpucounters.h:1542:62: error: unknown register name '%rcx' in 'asm'
cpucounters.h:1542:62: error: unknown register name '%rax' in 'asm'
make: *** [Makefile:56: cpucounters.o] Error 1
builder for '/nix/store/kb9yb4r4xpkbr6xdzps15xiq8q49nj5a-pcm-201710.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/kb9yb4r4xpkbr6xdzps15xiq8q49nj5a-pcm-201710.drv' failed
```
