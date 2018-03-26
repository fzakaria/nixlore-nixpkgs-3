From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc8{22,41}: Fix abi-depends non-determinism.
Date: Mon, 26 Mar 2018 15:28:00 +0000
Message-ID: <37867.c376207123@nixpkgs.nixlore.dev>
In-Reply-To: <37867@nixpkgs.nixlore.dev>
References: <37867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37867#issuecomment-376207123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37867&attempt_id=b14c479d-f058-43f0-bcd2-978cc9cfc371)

Attempted: haskell.compiler.ghc822, haskell.compiler.ghc841

Partial log (click to expand)
```
<<ghc: 505275296 bytes, 87 GCs, 7926603/17230240 avg/max bytes residency (5 samples), 38M in use, 0.002 INIT (0.018 elapsed), 1.863 MUT (2.583 elapsed), 0.753 GC (0.880 elapsed) :ghc>>
"/nix/store/h2ldlvqzamhi0kdlw600dclzdc9xqnzi-ghc-8.2.1-binary/bin/ghc" -hisuf hi -osuf  o -hcsuf hc -static  -H32m -O -Wall   -package-db libraries/bootstrapping.conf  -this-unit-id text-1.2.3.0 -hide-all-packages -i -ilibraries/text/. -ilibraries/text/dist-boot/build -Ilibraries/text/dist-boot/build -ilibraries/text/dist-boot/build/./autogen -Ilibraries/text/dist-boot/build/./autogen -Ilibraries/text/include -Ilibraries/text/dist-boot/build/include   -optP-DHAVE_DEEPSEQ -optP-DINTEGER_GMP -optP-include -optPlibraries/text/dist-boot/build/./autogen/cabal_macros.h -package-id array-0.5.2.0 -package-id base-4.10.0.0 -package-id binary-0.8.5.1 -package-id deepseq-1.4.3.0 -package-id ghc-prim-0.5.1.0 -package-id bytestring-0.10.8.2 -package-id integer-gmp-1.0.1.0 -Wall -fwarn-tabs -funbox-strict-fields -O2 -XHaskell98   -no-user-package-db -rtsopts  -fno-warn-deprecated-flags      -odir libraries/text/dist-boot/build -hidir libraries/text/dist-boot/build -stubdir libraries/text/dist-boot/build    -c libraries/text/./Data/Text/Read.hs -o libraries/text/dist-boot/build/Data/Text/Read.o
<<ghc: 5667312536 bytes, 536 GCs, 35523100/66730136 avg/max bytes residency (15 samples), 180M in use, 0.002 INIT (0.018 elapsed), 17.694 MUT (20.213 elapsed), 9.216 GC (9.939 elapsed) :ghc>>
"/nix/store/h2ldlvqzamhi0kdlw600dclzdc9xqnzi-ghc-8.2.1-binary/bin/ghc" -hisuf hi -osuf  o -hcsuf hc -static  -H32m -O -Wall  -Iincludes -Iincludes/dist -Iincludes/dist-derivedconstants/header -Iincludes/dist-ghcconstants/header -package-db libraries/bootstrapping.conf  -this-unit-id ghc-8.4.1 -hide-all-packages -i -icompiler/backpack -icompiler/basicTypes -icompiler/cmm -icompiler/codeGen -icompiler/coreSyn -icompiler/deSugar -icompiler/ghci -icompiler/hsSyn -icompiler/iface -icompiler/llvmGen -icompiler/main -icompiler/nativeGen -icompiler/parser -icompiler/prelude -icompiler/profiling -icompiler/rename -icompiler/simplCore -icompiler/simplStg -icompiler/specialise -icompiler/stgSyn -icompiler/stranal -icompiler/typecheck -icompiler/types -icompiler/utils -icompiler/vectorise -icompiler/stage1/build -Icompiler/stage1/build -icompiler/stage1/build/./autogen -Icompiler/stage1/build/./autogen -Icompiler/. -Icompiler/parser -Icompiler/utils -Icompiler/stage1 -Icompiler/stage1/build/. -Icompiler/stage1/build/parser -Icompiler/stage1/build/utils -Icompiler/stage1/build/stage1    -optP-include -optPcompiler/stage1/build/./autogen/cabal_macros.h -package-id base-4.10.0.0 -package-id deepseq-1.4.3.0 -package-id directory-1.3.0.2 -package-id process-1.6.1.0 -package-id bytestring-0.10.8.2 -package-id binary-0.8.5.1 -package-id time-1.8.0.2 -package-id containers-0.5.10.2 -package-id array-0.5.2.0 -package-id filepath-1.4.1.2 -package-id template-haskell-2.13.0.0 -package-id hpc-0.6.0.3 -package-id transformers-0.5.5.0 -package-id ghc-boot-8.4.1 -package-id ghc-boot-th-8.4.1 -package-id ghci-8.4.1 -package-id unix-2.7.2.2 -package-id terminfo-0.4.1.1 -Wall -Wno-name-shadowing -Wnoncanonical-monad-instances -Wnoncanonical-monadfail-instances -Wnoncanonical-monoid-instances -this-unit-id ghc -XHaskell2010 -XNoImplicitPrelude -DSTAGE=1 -Rghc-timing  -Wcpp-undef  -no-user-package-db -rtsopts        -odir compiler/stage1/build -hidir compiler/stage1/build -stubdir compiler/stage1/build    -c compiler/utils/GraphPpr.hs -o compiler/stage1/build/GraphPpr.o
<<ghc: 699981912 bytes, 155 GCs, 10868841/21681624 avg/max bytes residency (6 samples), 56M in use, 0.002 INIT (0.014 elapsed), 2.759 MUT (3.735 elapsed), 1.171 GC (1.346 elapsed) :ghc>>
<<ghc: 610544856 bytes, 118 GCs, 11732193/26576320 avg/max bytes residency (6 samples), 59M in use, 0.002 INIT (0.014 elapsed), 2.221 MUT (3.002 elapsed), 1.179 GC (1.402 elapsed) :ghc>>
<<ghc: 748323120 bytes, 80 GCs, 12173329/28489952 avg/max bytes residency (5 samples), 62M in use, 0.002 INIT (0.014 elapsed), 3.041 MUT (4.144 elapsed), 1.095 GC (1.263 elapsed) :ghc>>
building of '/nix/store/46yqdamgpriiv91mnilg02lq7bmxm4dx-ghc-8.2.2.drv' timed out after 1800 seconds
building of '/nix/store/8sxgavkfr6j7jp4f5i017hp1svp9wj61-ghc-8.4.1.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/46yqdamgpriiv91mnilg02lq7bmxm4dx-ghc-8.2.2.drv', '/nix/store/8sxgavkfr6j7jp4f5i017hp1svp9wj61-ghc-8.4.1.drv' failed
```
