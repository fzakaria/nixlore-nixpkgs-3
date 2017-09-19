From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: init 5.0
Date: Tue, 19 Sep 2017 17:18:43 +0000
Message-ID: <29541.c330610129@nixpkgs.nixlore.dev>
In-Reply-To: <29541@nixpkgs.nixlore.dev>
References: <29541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29541#issuecomment-330610129
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like something in the llvm build is trying to codesign on darwin.

```
x_dynamic.dir/lsan_thread.cc.o
[ 81%] Linking CXX shared library ../../../../lib/clang/5.0.0/lib/darwin/libclang_rt.lsan_osx_dynamic.dylib
ld: warning: linking against a dylib which is not safe for use in application extensions: /nix/store/550dnbd6xwdgv3nss7vr8zk8mpvhcx7d-libc++-4.0.1/lib/libc++.dylib
ld: warning: linking against a dylib which is not safe for use in application extensions: /nix/store/l8y6gvs5mnx0mb6dm4xbndvjhal5f0cp-libc++abi-5.0.0/lib/libc++abi.dylib
ld: warning: linking against a dylib which is not safe for use in application extensions: /nix/store/7ghdanyis355alwjrcrvlsfi7akc386q-Libsystem-osx-10.11.6/lib/libSystem.dylib
ld: warning: linking against a dylib which is not safe for use in application extensions: /nix/store/550dnbd6xwdgv3nss7vr8zk8mpvhcx7d-libc++-4.0.1/lib/libc++.dylib
ld: warning: linking against a dylib which is not safe for use in application extensions: /nix/store/l8y6gvs5mnx0mb6dm4xbndvjhal5f0cp-libc++abi-5.0.0/lib/libc++abi.dylib
ld: warning: linking against a dylib which is not safe for use in application extensions: /nix/store/7ghdanyis355alwjrcrvlsfi7akc386q-Libsystem-osx-10.11.6/lib/libSystem.dylib
/nix/store/hi7isb5axyx1h33nb5xyp0hwlcw7bp3k-bash-4.4-p12/bin/bash: codesign: command not found
make[2]: *** [projects/compiler-rt/lib/lsan/CMakeFiles/clang_rt.lsan_osx_dynamic.dir/build.make:384: lib/clang/5.0.0/lib/darwin/libclang_rt.lsan_osx_dynamic.dylib] Error 127
make[2]: *** Deleting file 'lib/clang/5.0.0/lib/darwin/libclang_rt.lsan_osx_dynamic.dylib'
make[1]: *** [CMakeFiles/Makefile2:15037: projects/compiler-rt/lib/lsan/CMakeFiles/clang_rt.lsan_osx_dynamic.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for ‘/nix/store/1fhimwr4ay7378y1hcrp92jgxgb5sj1m-llvm-5.0.0.drv’ failed with exit code 2
```

@dtzWill I don't have a problem with switching to clang-5 for 17.09 if everything looks ok, but the release managers should probably decide on that. Either way I can push a clang-5 stdenv to my wip jobset to see what breaks.
