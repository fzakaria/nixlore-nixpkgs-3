From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reproduce a Hydra build
Date: Sun, 24 Apr 2016 18:25:27 +0000
Message-ID: <14866.c214019233@nixpkgs.nixlore.dev>
In-Reply-To: <14866@nixpkgs.nixlore.dev>
References: <14866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14866#issuecomment-214019233
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I'm building c4626ad354ea1e7568d2ec8388871153925e7012 I get a following error:

```
Scanning dependencies of target Clib
[ 44%] Building C object core/clib/CMakeFiles/Clib.dir/src/detach.c.o
/tmp/nix-build-root-6.04.16.drv-1/root-6.04.16/core/clib/src/detach.c:28:23: fatal error: mmprivate.h: No such file or directory
compilation terminated.
core/clib/CMakeFiles/Clib.dir/build.make:62: recipe for target 'core/clib/CMakeFiles/Clib.dir/src/detach.c.o' failed
make[2]: *** [core/clib/CMakeFiles/Clib.dir/src/detach.c.o] Error 1
CMakeFiles/Makefile2:10512: recipe for target 'core/clib/CMakeFiles/Clib.dir/all' failed
make[1]: *** [core/clib/CMakeFiles/Clib.dir/all] Error 2
Makefile:149: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/ljk4dsck82xi29ss3x1sr1q6msn7b1dn-root-6.04.16.drv’ failed with exit code 2
error: build of ‘/nix/store/ljk4dsck82xi29ss3x1sr1q6msn7b1dn-root-6.04.16.drv’ failed
```

This one can't find "mmprivate.h". I ran git bisect to determine that the build was broken by 491f7f017c4dd247413d3367d4733541c797d9ea.
