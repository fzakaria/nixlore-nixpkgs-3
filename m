From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdb: init at 0.75
Date: Thu, 25 Oct 2018 18:29:33 +0000
Message-ID: <48114.c433158086@nixpkgs.nixlore.dev>
In-Reply-To: <48114@nixpkgs.nixlore.dev>
References: <48114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48114#issuecomment-433158086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48114&attempt_id=6fe83807-489c-44cc-92be-6e958c92f9ff)

Attempted: cdb

Partial log (click to expand)
```
chmod 755 compile
( ( ./compile tryulong32.c && ./load tryulong32 && \
./tryulong32 ) >/dev/null 2>&1 \
&& cat uint32.h2 || cat uint32.h1 ) > uint32.h
rm -f tryulong32.o tryulong32
./compile cdbget.c
./compile: line 3: exec: gcc: not found
make: *** [Makefile:120: cdbget.o] Error 127
builder for '/nix/store/5y9b0h1cb49y1gh699f8fbz9gxzs4r39-cdb-0.75.drv' failed with exit code 2
error: build of '/nix/store/5y9b0h1cb49y1gh699f8fbz9gxzs4r39-cdb-0.75.drv' failed
```
