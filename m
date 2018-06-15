From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pythonix: 0.1.0 -> 0.1.1
Date: Fri, 15 Jun 2018 11:29:14 +0000
Message-ID: <42065.c397592920@nixpkgs.nixlore.dev>
In-Reply-To: <42065@nixpkgs.nixlore.dev>
References: <42065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42065#issuecomment-397592920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42065&attempt_id=bc43e56d-7b12-47d4-a4f3-c73274452859)

Attempted: python3.pkgs.pythonix

Partial log (click to expand)
```
/nix/store/jpwsh1pzwnizdzqk2l266526j9ap1r5j-clang-wrapper-5.0.2/bin/c++ -Isrc/src@@nix@sha -Isrc -I../src -I/nix/store/2kjsky9h9h9klwb08f7h4vfkji3ii6ax-python3-3.6.5/include/python3.6m -I/nix/store/c31hd5m0i1hkyml99qh50p7f1p2wwyfb-nix-2.0.4-dev/include/nix -I/nix/store/cyb1vq511qrlca7lh0f7kscadr0ni55j-boehm-gc-7.6.6-dev/include -Xclang -fcolor-diagnostics -pipe -Wall -Winvalid-pch -Wnon-virtual-dtor -O3 -std=c++14 -std=c++17 -fvisibility=hidden  -MD -MQ 'src/src@@nix@sha/eval.cc.o' -MF 'src/src@@nix@sha/eval.cc.o.d' -o 'src/src@@nix@sha/eval.cc.o' -c ../src/eval.cc
../src/eval.cc:48:23: error: no member named '__cxa_exception_type' in 'std::exception_ptr'
    auto name = p ? p.__cxa_exception_type()->name() : "null";
                    ~ ^
1 error generated.
[3/5] Compiling C++ object 'src/src@@nix@sha/nix-to-python.cc.o'.
[4/5] Compiling C++ object 'src/src@@nix@sha/python-to-nix.cc.o'.
ninja: build stopped: subcommand failed.
builder for '/nix/store/52f1fk3n7ahrs6jfmdkqymy678r02dbk-pythonix-0.1.3.drv' failed with exit code 1
error: build of '/nix/store/52f1fk3n7ahrs6jfmdkqymy678r02dbk-pythonix-0.1.3.drv' failed
```
