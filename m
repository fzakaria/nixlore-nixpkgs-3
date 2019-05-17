From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openblas: Add enableStatic flag
Date: Fri, 17 May 2019 03:52:20 +0000
Message-ID: <61611.c493309872@nixpkgs.nixlore.dev>
In-Reply-To: <61611@nixpkgs.nixlore.dev>
References: <61611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61611#issuecomment-493309872
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer `pkgsStatic.openblas` errors out with

```
build flags: SHELL=/nix/store/5p8qcz6i13ymgf80kimhx2g9pb5r5nia-bash-4.4-p23/bin/bash BINARY=64 CC=x86_64-unknown-linux-musl-cc CROSS=1 DYNAMIC_ARCH=1 FC=x86_64-unknown-linux-musl-gfortran HOSTCC=cc INTERFACE64=1 NO_AVX512=1 NO_BINARY_MODE=1 NO_STATIC=1 NUM_THREADS=64 PREFIX=/nix/store/y5nm9bbxmy5vjyhiz9p1kak3gvgirc6m-openblas-0.3.5-x86_64-unknown-linux-musl TARGET=ATHLON USE_OPENMP=1
/nix/store/6k95q6vvnmspf3c0nm8q55sixsvmn9nc-binutils-2.31.1/bin/ld: cannot find -lc
collect2: error: ld returned 1 exit status
```

even on current `master`.
