From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: update default 5 -> 6
Date: Thu, 23 Aug 2018 21:55:33 +0000
Message-ID: <39986.c415583824@nixpkgs.nixlore.dev>
In-Reply-To: <39986@nixpkgs.nixlore.dev>
References: <39986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39986#issuecomment-415583824
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill I don't think we want to depend on libxml2 (same with ncurses actually), but it's a required build dependency IIRC. libxml2 isn't a runtime dependency now.

```
$ nix why-depends /nix/store/fv2l2w3w8931jcsv150c1pkb4l315gas-stdenv-darwin /nix/store/k4hyqqki1r4xfaja94r4hrnjlgnxh7v1-bootstrap-stage3-libxml2-2.9.8
/nix/store/fv2l2w3w8931jcsv150c1pkb4l315gas-stdenv-darwin
╚═══setup: …e-epoch-to-latest.sh /nix/store/wm35lw0kgpnjfybj1b1cp78s2ys3rhww-clang-wrapper-6.0.1".defaultBui…
    => /nix/store/wm35lw0kgpnjfybj1b1cp78s2ys3rhww-clang-wrapper-6.0.1
    ╚═══bin/clang: …k disable=SC2193.[[ "/nix/store/nbbznkx8imy3qx2934fwvdspl0h0vl2n-clang-6.0.1/bin/clang" = *++ ]]…
        => /nix/store/nbbznkx8imy3qx2934fwvdspl0h0vl2n-clang-6.0.1
        ╚═══lib/cmake/clang/ClangTargets-release.cmake: …RTED_SONAME_RELEASE "/nix/store/5d98z1k98ajwjgld86mcz3v0sclls7qj-llvm-6.0.1-lib/lib/libclang.dyl…
            => /nix/store/5d98z1k98ajwjgld86mcz3v0sclls7qj-llvm-6.0.1-lib
            ╚═══lib/libLLVM.dylib: ….x.................../nix/store/k4hyqqki1r4xfaja94r4hrnjlgnxh7v1-bootstrap-stage3-libxml2-2.9.8/…
                => /nix/store/k4hyqqki1r4xfaja94r4hrnjlgnxh7v1-bootstrap-stage3-libxml2-2.9.8

$ otool -L /nix/store/5d98z1k98ajwjgld86mcz3v0sclls7qj-llvm-6.0.1-lib/lib/libLLVM.dylib
/nix/store/5d98z1k98ajwjgld86mcz3v0sclls7qj-llvm-6.0.1-lib/lib/libLLVM.dylib:
        /nix/store/5d98z1k98ajwjgld86mcz3v0sclls7qj-llvm-6.0.1-lib/lib/libLLVM.dylib (compatibility version 1.0.0, current version 6.0.1)
        /nix/store/rxdymjw4v1y5hwffdvxwazpk7cfxch8c-libffi-3.2.1/lib/libffi.6.dylib (compatibility version 7.0.0, current version 7.4.0)
        /nix/store/nsk3c08c1k7443kmghjmm1bm9bhf301y-zlib-1.2.11/lib/libz.dylib (compatibility version 1.0.0, current version 1.2.11)
        /nix/store/v588bjpzfd0kqaln1fzvw5v84yk6cz1d-ncurses-6.1/lib/libncursesw.6.dylib (compatibility version 6.0.0, current version 6.0.0)
        /nix/store/ry3vw1brlkhl1dbn3d0j4kxzj66apqvi-Libsystem-osx-10.11.6/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1226.10.1)
        /nix/store/k4hyqqki1r4xfaja94r4hrnjlgnxh7v1-bootstrap-stage3-libxml2-2.9.8/lib/libxml2.2.dylib (compatibility version 12.0.0, current version 12.8.0)
        /nix/store/msjrcrk2kv31bd3lghg1v9003lch56y3-libc++-6.0.1/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
```
