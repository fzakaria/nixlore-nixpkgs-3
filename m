From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc: Check if forcing LLVM for musl builds is still necessary
Date: Sat, 11 May 2019 03:20:21 +0000
Message-ID: <61262.c491475187@nixpkgs.nixlore.dev>
In-Reply-To: <61262@nixpkgs.nixlore.dev>
References: <61262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61262#issuecomment-491475187
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, now it has encountered an error:
```
...
"inplace/bin/ghc-stage1" -optc-fno-stack-protector -optc-Wall -optc-Ilibraries/integer-gmp/dist-install/build/./autogen -optc-Ilibraries/integer-gmp/include -optc-Ilibraries/integer-gmp/dist-install/build/include -optc-std=c99 -optc-Wall -optc-I'/build/ghc-8.6.4/rts/dist/build' -optc-I'/build/ghc-8.6.4/includes' -optc-I'/build/ghc-8.6.4/includes/dist-derivedconstants/header' -optc-I'/nix/store/zqf4jcf4l6r64pbqs9n6bdgj83nfxx7c-libffi-3.2.1-x86_64-unknown-linux-musl-dev/include' -optc-I'/nix/store/zqf4jcf4l6r64pbqs9n6bdgj83nfxx7c-libffi-3.2.1-x86_64-unknown-linux-musl-dev/dist-install/build/include' -optc-Werror=unused-but-set-variable -optc-Wno-error=inline -optc-ffunction-sections -optc-fdata-sections -static  -O -H64m -Wall      -this-unit-id integer-gmp-1.0.2.0 -hide-all-packages -i -ilibraries/integer-gmp/src/ -ilibraries/integer-gmp/dist-install/build -Ilibraries/integer-gmp/dist-install/build -ilibraries/integer-gmp/dist-install/build/./autogen -Ilibraries/integer-gmp/dist-install/build/./autogen -Ilibraries/integer-gmp/include -Ilibraries/integer-gmp/dist-install/build/include    -optP-include -optPlibraries/integer-gmp/dist-install/build/./autogen/cabal_macros.h -package-id ghc-prim-0.5.3 -this-unit-id integer-gmp -Wall -XHaskell2010 -O2 -fllvm -fPIC  -no-user-package-db -rtsopts  -Wno-deprecated-flags     -Wnoncanonical-monad-instances  -c libraries/integer-gmp/cbits/wrappers.c -o libraries/integer-gmp/dist-install/build/cbits/wrappers.o
"inplace/bin/ghc-stage1" -optc-fno-stack-protector -optc-Wall -optc-Ilibraries/integer-gmp/dist-install/build/./autogen -optc-Ilibraries/integer-gmp/include -optc-Ilibraries/integer-gmp/dist-install/build/include -optc-std=c99 -optc-Wall -optc-I'/build/ghc-8.6.4/rts/dist/build' -optc-I'/build/ghc-8.6.4/includes' -optc-I'/build/ghc-8.6.4/includes/dist-derivedconstants/header' -optc-I'/nix/store/zqf4jcf4l6r64pbqs9n6bdgj83nfxx7c-libffi-3.2.1-x86_64-unknown-linux-musl-dev/include' -optc-I'/nix/store/zqf4jcf4l6r64pbqs9n6bdgj83nfxx7c-libffi-3.2.1-x86_64-unknown-linux-musl-dev/dist-install/build/include' -optc-Werror=unused-but-set-variable -optc-Wno-error=inline -optc-ffunction-sections -optc-fdata-sections -static -prof -eventlog  -O -H64m -Wall      -this-unit-id integer-gmp-1.0.2.0 -hide-all-packages -i -ilibraries/integer-gmp/src/ -ilibraries/integer-gmp/dist-install/build -Ilibraries/integer-gmp/dist-install/build -ilibraries/integer-gmp/dist-install/build/./autogen -Ilibraries/integer-gmp/dist-install/build/./autogen -Ilibraries/integer-gmp/include -Ilibraries/integer-gmp/dist-install/build/include    -optP-include -optPlibraries/integer-gmp/dist-install/build/./autogen/cabal_macros.h -package-id ghc-prim-0.5.3 -this-unit-id integer-gmp -Wall -XHaskell2010 -O2 -fllvm -fPIC  -no-user-package-db -rtsopts  -Wno-deprecated-flags     -Wnoncanonical-monad-instances  -c libraries/integer-gmp/cbits/wrappers.c -o libraries/integer-gmp/dist-install/build/cbits/wrappers.p_o
"inplace/bin/ghc-stage1" -optc-fno-stack-protector -optc-Wall -optc-Ilibraries/integer-gmp/dist-install/build/./autogen -optc-Ilibraries/integer-gmp/include -optc-Ilibraries/integer-gmp/dist-install/build/include -optc-std=c99 -optc-Wall -optc-I'/build/ghc-8.6.4/rts/dist/build' -optc-I'/build/ghc-8.6.4/includes' -optc-I'/build/ghc-8.6.4/includes/dist-derivedconstants/header' -optc-I'/nix/store/zqf4jcf4l6r64pbqs9n6bdgj83nfxx7c-libffi-3.2.1-x86_64-unknown-linux-musl-dev/include' -optc-I'/nix/store/zqf4jcf4l6r64pbqs9n6bdgj83nfxx7c-libffi-3.2.1-x86_64-unknown-linux-musl-dev/dist-install/build/include' -optc-Werror=unused-but-set-variable -optc-Wno-error=inline -optc-ffunction-sections -optc-fdata-sections -fPIC -dynamic  -O -H64m -Wall      -this-unit-id integer-gmp-1.0.2.0 -hide-all-packages -i -ilibraries/integer-gmp/src/ -ilibraries/integer-gmp/dist-install/build -Ilibraries/integer-gmp/dist-install/build -ilibraries/integer-gmp/dist-install/build/./autogen -Ilibraries/integer-gmp/dist-install/build/./autogen -Ilibraries/integer-gmp/include -Ilibraries/integer-gmp/dist-install/build/include    -optP-include -optPlibraries/integer-gmp/dist-install/build/./autogen/cabal_macros.h -package-id ghc-prim-0.5.3 -this-unit-id integer-gmp -Wall -XHaskell2010 -O2 -fllvm -fPIC  -no-user-package-db -rtsopts  -Wno-deprecated-flags     -Wnoncanonical-monad-instances  -c libraries/integer-gmp/cbits/wrappers.c -o libraries/integer-gmp/dist-install/build/cbits/wrappers.dyn_o
"inplace/bin/ghc-stage1" -static  -O -H64m -Wall      -this-unit-id base-4.12.0.0 -hide-all-packages -i -ilibraries/base/. -ilibraries/base/dist-install/build -Ilibraries/base/dist-install/build -ilibraries/base/dist-install/build/./autogen -Ilibraries/base/dist-install/build/./autogen -Ilibraries/base/include -Ilibraries/base/dist-install/build/include   -optP-DOPTIMISE_INTEGER_GCD_LCM -optP-include -optPlibraries/base/dist-install/build/./autogen/cabal_macros.h -package-id ghc-prim-0.5.3 -package-id integer-gmp-1.0.2.0 -package-id rts -this-unit-id base -Wcompat -Wnoncanonical-monad-instances -XHaskell2010 -O2 -fllvm -fPIC  -no-user-package-db -rtsopts  -Wno-trustworthy-safe -Wno-deprecated-flags     -Wnoncanonical-monad-instances  -c libraries/base/cbits/CastFloatWord.cmm -o libraries/base/dist-install/build/cbits/CastFloatWord.o

<no location info>: error:
    Warning: Couldn't figure out LLVM version!
             Make sure you have installed LLVM 6.0

<no location info>: error:
    Warning: Couldn't figure out LLVM version!
             Make sure you have installed LLVM 6.0
ghc-stage1: could not execute: opt
make[1]: *** [libraries/base/ghc.mk:4: libraries/base/dist-install/build/cbits/CastFloatWord.o] Error 1
make[1]: *** Waiting for unfinished jobs....
ghc-stage1: could not execute: opt
make[1]: *** [libraries/ghc-prim/ghc.mk:4: libraries/ghc-prim/dist-install/build/GHC/Types.o] Error 1
ghc-stage1: could not execute: opt
make[1]: *** [libraries/ghc-prim/ghc.mk:4: libraries/ghc-prim/dist-install/build/GHC/Types.p_o] Error 1
make: *** [Makefile:127: all] Error 2
builder for '/nix/store/6nx8xfvqihs5385f61b5jny1r77vwd62-x86_64-unknown-linux-musl-ghc-8.6.4.drv' failed with exit code 2
```
