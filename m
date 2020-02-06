From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: 3.3.1 -> 3.3.2
Date: Thu, 06 Feb 2020 17:25:35 +0000
Message-ID: <79336.c583016060@nixpkgs.nixlore.dev>
In-Reply-To: <79336@nixpkgs.nixlore.dev>
References: <79336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79336#issuecomment-583016060
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` has 1 failure unrelated to glfw:
```
builder for '/nix/store/spsvfq6079d98sfsk83pdv4my72fidy5-arrayfire-3.6.4.drv' failed with exit code 2; last 10 log lines:
    138 | #error -- unsupported GNU version! gcc versions later than 8 are not supported!
        |  ^~~~~
  CMake Error at cuda_compile_24_generated_thrust_sort_by_key_impl_uchar_1.cu.o.Release.cmake:220 (message):
    Error generating
    /build/arrayfire-full-3.6.4/build/src/backend/cuda/CMakeFiles/cuda_compile_24.dir/kernel/thrust_sort_by_key/./cuda_compile_24_generated_thrust_sort_by_key_impl_uchar_1.cu.o


  make[2]: *** [src/backend/cuda/CMakeFiles/cuda_thrust_sort_by_key.dir/build.make:198: src/backend/cuda/CMakeFiles/cuda_compile_24.dir/kernel/thrust_sort_by_key/cuda_compile_24_generated_thrust_sort_by_key_impl_uchar_1.cu.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:680: src/backend/cuda/CMakeFiles/cuda_thrust_sort_by_key.dir/all] Error 2
  make: *** [Makefile:152: all] Error 2
cannot build derivation '/nix/store/z1ww5r1fnlfvcgs1h0cgqhnfy4hrd874-forge-1.0.4.drv': 1 dependencies couldn't be built

```
Result of `nixpkgs-review pr 79336` [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:
- forge (glfw3)

  11 package built:
- ccextractor (glfw3)
  - embree2 (glfw3)
  - glfw (glfw3)
  - glslviewer (glfw3)
  - goxel (glfw3)
  - idrisPackages.glfw (glfw3)
  - io (glfw3)
  - luxcorerender (glfw3)
  - tev (glfw3)
  - vcv-rack (glfw3)
  - vlang (glfw3)
