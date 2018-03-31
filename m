From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix monero-gui build
Date: Sat, 31 Mar 2018 13:34:16 +0000
Message-ID: <38218.c377693384@nixpkgs.nixlore.dev>
In-Reply-To: <38218@nixpkgs.nixlore.dev>
References: <38218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38218#issuecomment-377693384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38218&attempt_id=816a656f-3d36-4784-9415-130893009977)

Attempted: monero, monero-gui

Partial log (click to expand)
```
[ 93%] Linking CXX executable ../../bin/monerod
clang-5.0: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
ld: framework not found PCSC
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [src/daemon/CMakeFiles/daemon.dir/build.make:285: bin/monerod] Error 1
make[1]: *** [CMakeFiles/Makefile2:2892: src/daemon/CMakeFiles/daemon.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/kfh8znhdz79xka2h262128i5dmhwxwqq-monero-0.12.0.0.drv' failed with exit code 2
cannot build derivation '/nix/store/zxm9fx8zfbmmgh6xlwnna92my7lkm54p-monero-gui-2018-03-30.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/kfh8znhdz79xka2h262128i5dmhwxwqq-monero-0.12.0.0.drv', '/nix/store/zxm9fx8zfbmmgh6xlwnna92my7lkm54p-monero-gui-2018-03-30.drv' failed
```
