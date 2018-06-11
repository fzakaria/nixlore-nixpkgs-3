From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gshogi: init at 0.5.1
Date: Mon, 11 Jun 2018 18:47:55 +0000
Message-ID: <41840.c396346336@nixpkgs.nixlore.dev>
In-Reply-To: <41840@nixpkgs.nixlore.dev>
References: <41840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41840#issuecomment-396346336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41840&attempt_id=d8dc9700-a9be-4b6a-9f9c-b97691ba9dc5)

Attempted: gshogi

Partial log (click to expand)
```
engine/gnushogi.h:164:13: error: conflicting types for 'setlinebuf'
extern void setlinebuf(FILE *__stream);
            ^
/nix/store/xn55wd7nimdi085kji54mrrqqnqvcasz-Libsystem-osx-10.11.6/include/stdio.h:461:6: note: previous declaration is here
int      setlinebuf(FILE *);
         ^
1 error generated.
error: command 'clang' failed with exit status 1
builder for '/nix/store/pbnqxg9zgcy07947jxhqwkg40iv2lz50-gshogi-0.5.1.drv' failed with exit code 1
error: build of '/nix/store/pbnqxg9zgcy07947jxhqwkg40iv2lz50-gshogi-0.5.1.drv' failed
```
