From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix clblas and libgpuarray on darwin
Date: Sun, 15 Apr 2018 23:57:42 +0000
Message-ID: <38971.c381448403@nixpkgs.nixlore.dev>
In-Reply-To: <38971@nixpkgs.nixlore.dev>
References: <38971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38971#issuecomment-381448403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38971&attempt_id=b34a1912-fd9e-4072-bf6d-715a4831e722)

Attempted: python3Packages.Theano, python2Packages.Theano, python27Packages.libgpuarray, python3Packages.libgpuarray, clblas

Partial log (click to expand)
```
                module = PyImport_ImportModuleLevelObject(
                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 warning generated.
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
building of '/nix/store/x9ff903kpnmmvf39cdw4pbp08rl30mmh-python3.6-Cython-0.28.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/33fsl0n5nmyiwvkzq4mh80v1nzb55r14-python3.6-libgpuarray-0.7.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/snhqdl4ihcba1cr9ky1rwavlv052mi5q-python3.6-Theano-1.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/33fsl0n5nmyiwvkzq4mh80v1nzb55r14-python3.6-libgpuarray-0.7.5.drv', '/nix/store/snhqdl4ihcba1cr9ky1rwavlv052mi5q-python3.6-Theano-1.0.1.drv' failed
```
