From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Thu, 03 Dec 2026 15:35:31 +0000
Message-ID: <596488.c7383403240@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7383403240
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203153531.i3a8xS-bWMt-d5C2x2V5JiJ8LjYmIlbLfoYkakf5Qts@z>

I wanted to give a quick update on my review. I’ve gone down a rabbit hole of adding ARM64EC as a cross-compilation target to Nixpkgs. I should be opening a PR for that later today.

With ARM64EC as a cross-compilation target, the runtimes stuff can be dropped because we can build a sysroot out of the target’s stdenv. Most of the `postPatch` can be dropped as well because everything is laid out or configured the way Clang expects it to be. I’ve also confirmed it allows building on aarch64-linux.

(I assume the same DLLs are useful for Wine on Linux users.)

```nix
  mkSysroot =
    cross:
    let
      inherit (cross.windows) pthreads;

      llvmPackages = cross.llvmPackages.overrideScope (
        final: prev: {
          libcxx = prev.libcxx.override { enableShared = false; };
          libunwind = prev.libunwind.override { enableShared = false; };
          stdenv = overrideCC prev.stdenv (prev.stdenv.cc.override { inherit (final) libcxx; });
        }
      );

      inherit (llvmPackages) stdenv;

      triple = cross.stdenv.hostPlatform.config;
    in
    buildEnv {
      name = "${triple}-fex-sysroot";

      paths = [
        stdenv.cc
        stdenv.cc.bintools
        stdenv.cc.libcxx
      ];

      pathsToLink = [
        "/bin"
        "/lib"
      ];

      # Only the pthread headers are needed.
      postBuild = ''
        mkdir "$out/include"
        ln -s ${lib.getInclude pthreads}/include/{sched.h,pthread.h,pthread_compat.h} "$out/include/"
      '';
    };

  sysroot_aarch64 = mkSysroot pkgsCross.mingw-ucrt-aarch64;
  sysroot_arm64ec = mkSysroot pkgsCross.mingw-ucrt-arm64ec;
```

My hope is that this might also let us use LLVM from Nixpkgs to build Wine instead of relying on llvm-mingw’s binaries.
