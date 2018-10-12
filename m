From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.5 -> 1.3.6
Date: Fri, 12 Oct 2018 22:40:56 +0000
Message-ID: <47965.c429481808@nixpkgs.nixlore.dev>
In-Reply-To: <47965@nixpkgs.nixlore.dev>
References: <47965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47965#issuecomment-429481808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47965&attempt_id=9fb4d5b1-1adc-4967-9db5-8728886ba2a3)

Attempted: zstd

Partial log (click to expand)
```
--rm    : remove source file(s) after successful de/compression
 -k     : preserve source file(s) (default)
 -h/-H  : display help/long help and exit
roundTripTest: ./datagen -g512K  |  ../programs/zstd -v |  ../programs/zstd -d
./playTests.sh: line 24: md5: command not found
make[1]: *** [Makefile:335: test-zstd] Error 127
make[1]: Leaving directory '/private/tmp/nix-build-zstd-1.3.6.drv-0/source/tests'
make: *** [Makefile:73: shortest] Error 2
builder for '/nix/store/21lknfx4hlvavlxrs2cby179x0dqdgmk-zstd-1.3.6.drv' failed with exit code 2
error: build of '/nix/store/21lknfx4hlvavlxrs2cby179x0dqdgmk-zstd-1.3.6.drv' failed
```
