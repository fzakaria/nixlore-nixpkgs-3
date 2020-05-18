From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Mon, 18 May 2020 16:33:07 +0000
Message-ID: <84117.c630298614@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-630298614
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please ignore the PR above, was a mistake.

unicorn master does not seem to work either though it gets a bit further:
```
[ 57%] Building CXX object src/core/CMakeFiles/core.dir/constants.cpp.o
/build/source/src/core/arm/unicorn/arm_unicorn.cpp: In static member function 'static void Core::ARM_Unicorn::InterruptHook(uc_engine*, u32, void*)':
/build/source/src/core/arm/unicorn/arm_unicorn.cpp:271:29: error: 'UC_ARM64_REG_ESR' was not declared in this scope; did you mean 'UC_ARM64_REG_LR'?
  271 |     CHECKED(uc_reg_read(uc, UC_ARM64_REG_ESR, &esr));
      |                             ^~~~~~~~~~~~~~~~
/build/source/src/core/arm/unicorn/arm_unicorn.cpp:36:27: note: in definition of macro 'CHECKED'
   36 |         if (auto _cerr = (expr)) {                                                                 \
      |                           ^~~~
make[2]: *** [src/core/CMakeFiles/core.dir/build.make:109: src/core/CMakeFiles/core.dir/arm/unicorn/arm_unicorn.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1221: src/core/CMakeFiles/core.dir/all] Error 2
make: *** [Makefile:161: all] Error 2
builder for '/nix/store/27ixjh1pimisfsbwwm4k75a89f0v7j5n-yuzu-unstable-2020-04-25.drv' failed with exit code 2
error: build of '/nix/store/27ixjh1pimisfsbwwm4k75a89f0v7j5n-yuzu-unstable-2020-04-25.drv' failed
```

Missing function is added [here](https://github.com/yuzu-emu/unicorn/commit/73f45735354396766a4bfb26d0b96b06e5cf31b2) i think, i guess we should upstream that, or use it as a patch? Not sure if we can patch external packages from this one. (Note that the release has even more missing stuff, master compiles fine with this added.)
