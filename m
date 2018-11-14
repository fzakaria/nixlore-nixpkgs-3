From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 2.7 -> 2.9
Date: Wed, 14 Nov 2018 20:50:09 +0000
Message-ID: <50362.c438813312@nixpkgs.nixlore.dev>
In-Reply-To: <50362@nixpkgs.nixlore.dev>
References: <50362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50362#issuecomment-438813312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50362&attempt_id=d87a8ecb-9d4a-4b48-9d66-8e47c14835ee)

Attempted: x265

Partial log (click to expand)
```
[ 96%] Building CXX object CMakeFiles/cli.dir/output/yuv.cpp.o
[ 98%] Building CXX object CMakeFiles/cli.dir/x265.cpp.o
[100%] Linking CXX executable x265
libx265.so.165: undefined reference to `x265::detect512()'
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/cli.dir/build.make:205: x265] Error 1
make[1]: *** [CMakeFiles/Makefile2:213: CMakeFiles/cli.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/ikwmknn9m66yqmgwafh7lkjrlcdi64s9-x265-2.9.drv' failed with exit code 2
error: build of '/nix/store/ikwmknn9m66yqmgwafh7lkjrlcdi64s9-x265-2.9.drv' failed
```
