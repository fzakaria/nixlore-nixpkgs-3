From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owl-lisp: 0.1.15 -> 0.1.16
Date: Fri, 08 Jun 2018 08:53:10 +0000
Message-ID: <41663.c395695746@nixpkgs.nixlore.dev>
In-Reply-To: <41663@nixpkgs.nixlore.dev>
References: <41663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41663#issuecomment-395695746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41663&attempt_id=f9c0be9b-4fc8-4859-9e7d-2bbd888e4045)

Attempted: owl-lisp

Partial log (click to expand)
```
c/vm.c:584:41: error: use of undeclared identifier 'CLOCK_THREAD_CPUTIME_ID'
CLOCK_PROCESS_CPUTIME_ID,CLOCK_REALTIME,CLOCK_THREAD_CPUTIME_ID
                                        ^
c/vm.c:586:40: error: invalid application of 'sizeof' to an incomplete type 'const word []'
return onum(sysconst[immval(a)%(sizeof sysconst/W)],0);}
                                       ^~~~~~~~
1 warning and 5 errors generated.
make: *** [Makefile:35: bin/vm] Error 1
builder for '/nix/store/2bi8ljvgn7fdflvkcf4qahf4wl0dsi3z-owl-lisp-0.1.16.drv' failed with exit code 2
error: build of '/nix/store/2bi8ljvgn7fdflvkcf4qahf4wl0dsi3z-owl-lisp-0.1.16.drv' failed
```
