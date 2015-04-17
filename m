From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy with openblas doesn't seem to actually use openblas
Date: Fri, 17 Apr 2015 08:44:51 +0000
Message-ID: <6772.c93945201@nixpkgs.nixlore.dev>
In-Reply-To: <6772@nixpkgs.nixlore.dev>
References: <6772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6772#issuecomment-93945201
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed ./pkgs/development/libraries/science/math/openblas/default.nix to

```
  makeFlags = [
    "DYNAMIC_ARCH=1"
    "TARGET=GENERIC"
    "NUM_THREADS=64"
    "FC=gfortran"
    "CC=gcc"
    ''PREFIX="''$(out)"''
  ];
```

which is what debian does but that doesn't build:

```
ar: `u' modifier ignored since `D' is the default (see `U')
ar: strmm_kernel_LN_PRESCOTT.o: No such file or directory
../Makefile.tail:52: recipe for target 'kernel' failed
```
