From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm for windows cross compiler
Date: Mon, 22 Apr 2019 04:09:49 +0000
Message-ID: <59865.c485319084@nixpkgs.nixlore.dev>
In-Reply-To: <59865@nixpkgs.nixlore.dev>
References: <59865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59865#issuecomment-485319084
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... We are using ncg right now and getting this error:

```
"inplace/bin/hsc2hs" '--cc=/nix/store/gbpi592v6q4dvb94k4j0f261pjhwj5v2-x86_64-pc-mingw32-stage-final-gcc-debug-wrapper-7.4.0/bin/x86_64-pc-mingw32-cc' '--ld=/nix/store/gbpi592v6q4dvb94k4j0f261pjhwj5v2-x86_64-pc-mingw32-stage-final-gcc-debug-wrapper-7.4.0/bin/x86_64-pc-mingw32-cc'  --cross-safe  --cflag=-Wall --cflag=-fno-stack-protector   --cross-compile --cflag=-Dx86_64_HOST_ARCH --cflag=-Dmingw32_HOST_OS --cflag=-D__GLASGOW_HASKELL__=804 '--cflag=-fno-stack-protector' '--cflag=-Wall' '--cflag=-Ilibraries/Win32/dist-install/build/./autogen' '--cflag=-Ilibraries/Win32/include' '--cflag=-Ilibraries/Win32/dist-install/build/include' '--cflag=-fno-strict-aliasing' '--cflag=-Wall' '--cflag=-I/build/ghc-8.4.4/libraries/bytestring/include' '--cflag=-I/build/ghc-8.4.4/libraries/bytestring/dist-install/build/include' '--cflag=-I/build/ghc-8.4.4/libraries/bytestring/dist-install/build/include' '--cflag=-I/build/ghc-8.4.4/libraries/bytestring/dist-install/build/dist-install/build/include' '--cflag=-I/build/ghc-8.4.4/libraries/base/include' '--cflag=-I/build/ghc-8.4.4/libraries/base/dist-install/build/include' '--cflag=-I/build/ghc-8.4.4/libraries/base/dist-install/build/include' '--cflag=-I/build/ghc-8.4.4/libraries/base/dist-install/build/dist-install/build/include' '--cflag=-I/build/ghc-8.4.4/libraries/integer-gmp/include' '--cflag=-I/build/ghc-8.4.4/libraries/integer-gmp/dist-install/build/include' '--cflag=-I/build/ghc-8.4.4/libraries/integer-gmp/dist-install/build/include' '--cflag=-I/build/ghc-8.4.4/libraries/integer-gmp/dist-install/build/dist-install/build/include' '--cflag=-I/build/ghc-8.4.4/rts/dist/build' '--cflag=-I/build/ghc-8.4.4/includes' '--cflag=-I/build/ghc-8.4.4/includes/dist-derivedconstants/header' '--cflag=-Werror=unused-but-set-variable' '--cflag=-Wno-error=inline'  --cflag=-Ilibraries/Win32/dist-install/build/./autogen --cflag=-include --cflag=libraries/Win32/dist-install/build/./autogen/cabal_macros.h   libraries/Win32/./Graphics/Win32/Misc.hsc -o libraries/Win32/dist-install/build/Graphics/Win32/Misc.hs
Misc.hsc: In function '_hsc2hs_test8':
Misc.hsc:70:20: error: storage size of 'test_array' isn't constant
Misc.hsc:70:20: warning: unused variable 'test_array' [-Wunused-variable]
Misc.hsc:70:20: error: storage size of 'test_array' isn't constant
Misc.hsc:70:20: warning: unused variable 'test_array' [-Wunused-variable]
Misc.hsc:70:20: error: storage size of 'test_array' isn't constant
Misc.hsc:70:20: warning: unused variable 'test_array' [-Wunused-variable]
Misc.hsc:70:20: error: storage size of 'test_array' isn't constant
Misc.hsc:70:20: warning: unused variable 'test_array' [-Wunused-variable]
Misc.hsc:70:20: error: storage size of 'test_array' isn't constant
Misc.hsc:70:20: warning: unused variable 'test_array' [-Wunused-variable]
Misc.hsc:70:20: error: storage size of 'test_array' isn't constant
Misc.hsc:70:20: warning: unused variable 'test_array' [-Wunused-variable]
Misc.hsc:70:20: error: storage size of 'test_array' isn't constant
Misc.hsc:70:20: warning: unused variable 'test_array' [-Wunused-variable]
Misc.hsc:70:20: error: storage size of 'test_array' isn't constant
Misc.hsc:70:20: warning: unused variable 'test_array' [-Wunused-variable]
Misc.hsc:70:20: error: storage size of 'test_array' isn't constant
Misc.hsc:70:20: warning: unused variable 'test_array' [-Wunused-variable]
Misc.hsc: In function '_hsc2hs_test10':
Misc.hsc:82:20: error: storage size of 'test_array' isn't constant
Misc.hsc:82:20: warning: unused variable 'test_array' [-Wunused-variable]
Misc.hsc:82:20: error: storage size of 'test_array' isn't constant
Misc.hsc:82:20: warning: unused variable 'test_array' [-Wunused-variable]
Misc.hsc:82:20: error: storage size of 'test_array' isn't constant
Misc.hsc:82:20: warning: unused variable 'test_array' [-Wunused-variable]
Misc.hsc:82:20: error: storage size of 'test_array' isn't constant
Misc.hsc:82:20: warning: unused variable 'test_array' [-Wunused-variable]
Misc.hsc:82:20: error: storage size of 'test_array' isn't constant
Misc.hsc:82:20: warning: unused variable 'test_array' [-Wunused-variable]
compilation failed
libraries/Win32/ghc.mk:4: libraries/Win32/dist-install/build/.depend-v-p.haskell: No such file or directory
make[1]: *** [libraries/Win32/ghc.mk:4: libraries/Win32/dist-install/build/Graphics/Win32/Misc.hs] Error 1
make[1]: *** Waiting for unfinished jobs....
make: *** [Makefile:127: all] Error 2
```

https://hydra.nixos.org/build/92403485

ghc-8.4.4 should cross compile to windows correct?
