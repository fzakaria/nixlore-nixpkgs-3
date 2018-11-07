From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] atlas: remove
Date: Wed, 07 Nov 2018 08:18:48 +0000
Message-ID: <49776.c436541088@nixpkgs.nixlore.dev>
In-Reply-To: <49776@nixpkgs.nixlore.dev>
References: <49776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49776#issuecomment-436541088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49776&attempt_id=75af20b0-4b17-43f9-b258-b573964ae20d)

Attempted: petsc, shogun, giac, openblas

The following builds were skipped because they don't evaluate on x86_64-linux: openmodelica

Partial log (click to expand)
```
In file included from /build/source/src/shogun/classifier/svm/NewtonSVM.cpp:19:0:
/build/source/src/shogun/mathematics/lapack.h:37:10: fatal error: cblas.h: No such file or directory
 #include <cblas.h>
          ^~~~~~~~~
compilation terminated.
make[2]: *** [src/shogun/CMakeFiles/libshogun.dir/build.make:1381: src/shogun/CMakeFiles/libshogun.dir/classifier/svm/NewtonSVM.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:204: src/shogun/CMakeFiles/libshogun.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/3wrvkrv5hg5rjlv8j2zqn0ancwms8gga-shogun-6.0.0.drv' failed with exit code 2
error: build of '/nix/store/3wrvkrv5hg5rjlv8j2zqn0ancwms8gga-shogun-6.0.0.drv' failed
```
