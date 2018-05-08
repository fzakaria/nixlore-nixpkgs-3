From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Tue, 08 May 2018 07:39:10 +0000
Message-ID: <35482.c387313667@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-387313667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=e14d0217-6c2e-4c69-a0ea-75a040ba6638)

Attempted: bulletml, rrootage

Partial log (click to expand)
```
c++ -c -Wall -Wno-unknown-pragmas -Wno-format -O2   tinyxmlerror.cpp -o tinyxmlerror.o
g++ -o xmltest  tinyxml.o tinyxmlparser.o xmltest.o tinyxmlerror.o
/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash: g++: command not found
make[1]: *** [Makefile:101: xmltest] Error 127
make[1]: Leaving directory '/private/tmp/nix-build-bulletml-0.0.6.drv-0/bulletml/src/tinyxml'
make: *** [Makefile:33: tinyxml/tinyxml.o] Error 2
make: Leaving directory '/private/tmp/nix-build-bulletml-0.0.6.drv-0/bulletml/src'
builder for '/nix/store/skgk5qsa8ia66gv89z7al0iiba29zqc2-bulletml-0.0.6.drv' failed with exit code 2
cannot build derivation '/nix/store/bav2spdqnyjfijwqjjmny2yyb0k0779s-rrootage-0.23a.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bav2spdqnyjfijwqjjmny2yyb0k0779s-rrootage-0.23a.drv', '/nix/store/skgk5qsa8ia66gv89z7al0iiba29zqc2-bulletml-0.0.6.drv' failed
```
