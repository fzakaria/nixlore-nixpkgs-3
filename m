From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] live555: 2018.02.28 -> 2018.07.07
Date: Sun, 15 Jul 2018 22:37:14 +0000
Message-ID: <43586.c405123642@nixpkgs.nixlore.dev>
In-Reply-To: <43586@nixpkgs.nixlore.dev>
References: <43586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43586#issuecomment-405123642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43586&attempt_id=65589bce-bd8a-464b-9b1a-1677b7565e9a)

Attempted: live555

Partial log (click to expand)
```
c++ -c -Iinclude -I../UsageEnvironment/include -I.  -DBSD=1 -O -DSOCKLEN_T=socklen_t -DHAVE_SOCKADDR_LEN=1 -DTIME_BASE=int -DNEED_XLOCALE_H=1 -Wall GroupsockHelper.cpp
GroupsockHelper.cpp:231:37: error: use of undeclared identifier 'TCP_KEEPIDLE'
  if (setsockopt(sock, IPPROTO_TCP, TCP_KEEPIDLE, (void*)&keepalive_time, sizeof keepalive_time) < 0) {
                                    ^
1 error generated.
make[1]: *** [Makefile:31: GroupsockHelper.o] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-live555-2018.07.07.drv-0/live/groupsock'
make: *** [Makefile:34: all] Error 2
builder for '/nix/store/azj64zn6yy5grj1bylqf0d0j4pmg4i1r-live555-2018.07.07.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/azj64zn6yy5grj1bylqf0d0j4pmg4i1r-live555-2018.07.07.drv' failed
```
