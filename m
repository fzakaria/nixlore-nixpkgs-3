From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] Numerical computing overhaul
Date: Tue, 09 Jun 2015 10:13:50 +0000
Message-ID: <8182.c110301516@nixpkgs.nixlore.dev>
In-Reply-To: <8182@nixpkgs.nixlore.dev>
References: <8182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8182#issuecomment-110301516
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've tested this on darwin. looks like clang (from xcode) does not support `USE_OPENMP=1` option for openblas. i get 

```
building path(s) ‘/nix/store/w3jgr6926p0hn0b8shj96hkh1y5v7wqj-openblas-0.2.14’
unpacking sources
unpacking source archive /nix/store/arpi0lqjwfaj4xg4yfri16w0s3jvp53q-openblas-0.2.14.tar.gz
source root is xianyi-OpenBLAS-2b0d8a8
patching sources
configuring
no configure script, doing nothing
building
make flags: SHELL=/nix/store/sl3scf6za8b9bpr4ynfkfh6sqn3rcdvl-bash-4.3-p33/bin/bash DYNAMIC_ARCH=1 NUM_THREADS=64 MACOSX_DEPLOYMENT_TARGET=10.9 FC=gfortran CC=clang PREFIX="$(out)" BINARY=64 USE_OPENMP=1 INTERFACE64=0   
Makefile.system:379: *** OpenBLAS: Clang didn't support OpenMP yet..  Stop.
```

without `USE_OPENMP=1` option openblas builds fine on darwin.
i've only tested `nix-build -A pythonPackages.scipy`.
