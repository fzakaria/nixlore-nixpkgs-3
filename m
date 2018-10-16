From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coturn: 4.5.0.7 -> 4.5.0.8
Date: Tue, 16 Oct 2018 07:00:46 +0000
Message-ID: <48525.c430123707@nixpkgs.nixlore.dev>
In-Reply-To: <48525@nixpkgs.nixlore.dev>
References: <48525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48525#issuecomment-430123707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48525&attempt_id=7a76b445-891b-4872-bd3b-e15c6a933d71)

Attempted: coturn

Partial log (click to expand)
```
        clock_gettime(CLOCK_REALTIME,&times);
        ^
src/apps/relay/mainrelay.c:1005:2: warning: this function declaration is not a prototype [-Wstrict-prototypes]
src/apps/relay/mainrelay.c:1005:16: error: use of undeclared identifier 'CLOCK_REALTIME'
        clock_gettime(CLOCK_REALTIME,&times);
                      ^
2 warnings and 1 error generated.
make: *** [Makefile:136: bin/turnserver] Error 1
builder for '/nix/store/9ns7isp1m5lcqqfi70x3i1jcjfxx0r43-coturn-4.5.0.8.drv' failed with exit code 2
error: build of '/nix/store/9ns7isp1m5lcqqfi70x3i1jcjfxx0r43-coturn-4.5.0.8.drv' failed
```
