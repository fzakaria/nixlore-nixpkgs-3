From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp_ethereum: mark as broken
Date: Mon, 05 Mar 2018 09:45:51 +0000
Message-ID: <36156.c370364194@nixpkgs.nixlore.dev>
In-Reply-To: <36156@nixpkgs.nixlore.dev>
References: <36156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36156#issuecomment-370364194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36156&attempt_id=a71aa5c8-be06-4820-a3f8-2367ba70a140)

Partial log (click to expand)
```
../libcpuid/.libs/libcpuid.so: undefined reference to `exec_cpuid'
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:388: cpuid_tool] Error 1
make[2]: Leaving directory '/build/source/cpuid_tool'
make[1]: *** [Makefile:459: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:368: all] Error 2
builder for '/nix/store/00bk0b6iw7alcffgncnj3lxrqh7k72hm-libcpuid-0.4.0.drv' failed with exit code 2
cannot build derivation '/nix/store/v3czdjg1krdhm8mighx5zpmll8x2fd7q-cpp-ethereum-1.3.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/v3czdjg1krdhm8mighx5zpmll8x2fd7q-cpp-ethereum-1.3.0.drv' failed
```
