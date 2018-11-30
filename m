From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reptyr: enable on 32-bit ARM Linux and x86 FreeBSD
Date: Fri, 30 Nov 2018 02:05:19 +0000
Message-ID: <51259.c443064330@nixpkgs.nixlore.dev>
In-Reply-To: <51259@nixpkgs.nixlore.dev>
References: <51259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51259#issuecomment-443064330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51259&attempt_id=feb45ec0-b29c-48ec-ae81-c77dca1f2379)

Attempted: reptyr

Partial log (click to expand)
```
build flags: SHELL=/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/bash PREFIX=\$\(out\)
gcc -Wall -Werror -D_GNU_SOURCE -g   -c -o reptyr.o reptyr.c
In file included from platform/platform.h:28:0,
                 from reptyr.c:37:
platform/../ptrace.h:66:14: error: field 'user' has incomplete type
  struct user user;
              ^~~~
make: *** [<builtin>: reptyr.o] Error 1
builder for '/nix/store/4lx8qfb8sik1y32dspanm90sv9ahrhcj-reptyr-0.6.2.drv' failed with exit code 2
error: build of '/nix/store/4lx8qfb8sik1y32dspanm90sv9ahrhcj-reptyr-0.6.2.drv' failed
```
