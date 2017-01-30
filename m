From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epstool: add new pacakge at version 3.08
Date: Mon, 30 Jan 2017 01:58:13 +0000
Message-ID: <22282.c275965623@nixpkgs.nixlore.dev>
In-Reply-To: <22282@nixpkgs.nixlore.dev>
References: <22282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22282#issuecomment-275965623
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis build failure is relevant. I also experience the same failure on my NixOS machine:
```
/nix/store/49hz360b2i923wg8dcccwlbqc8yv4yii-glibc-2.24-dev/include/bits/fcntl2.h:50:4: error: call to '__open_missing_mode' declared with attribute error: open with O_CREAT or O_TMPFILE in second argument needs 3 arguments
    __open_missing_mode ();
    ^
In function 'open',
    inlined from 'exec_program.constprop' at ./src/epstool.c:2835:13:
/nix/store/49hz360b2i923wg8dcccwlbqc8yv4yii-glibc-2.24-dev/include/bits/fcntl2.h:50:4: error: call to '__open_missing_mode' declared with attribute error: open with O_CREAT or O_TMPFILE in second argument needs 3 arguments
    __open_missing_mode ();
    ^
make: *** [src/common.mak:205: epsobj/epstool.o] Error 1
builder for ‘/nix/store/vcjxygbips999pdawy9dvyfl88n5ksrc-epstool-3.08.drv’ failed with exit code 2
error: build of ‘/nix/store/vcjxygbips999pdawy9dvyfl88n5ksrc-epstool-3.08.drv’ failed
```
