From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc8{22,41}: Fix abi-depends non-determinism.
Date: Mon, 26 Mar 2018 17:01:46 +0000
Message-ID: <37867.c376238059@nixpkgs.nixlore.dev>
In-Reply-To: <37867@nixpkgs.nixlore.dev>
References: <37867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37867#issuecomment-376238059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37867&attempt_id=ba07e202-4352-427d-8642-5b64eb5f6fe2)

Attempted: haskell.compiler.ghc822, haskell.compiler.ghc841

Partial log (click to expand)
```
<<ghc: 269810328 bytes, 58 GCs, 13423608/31099696 avg/max bytes residency (6 samples), 70M in use, 0.003 INIT (0.003 elapsed), 0.964 MUT (1.756 elapsed), 0.870 GC (0.961 elapsed) :ghc>>
<<ghc: 2873473632 bytes, 166 GCs, 57636899/216831520 avg/max bytes residency (9 samples), 453M in use, 0.001 INIT (0.002 elapsed), 8.848 MUT (16.158 elapsed), 7.388 GC (8.289 elapsed) :ghc>>
"/nix/store/zx62zsywigqgq92q1ci4p4c2zlr8blra-ghc-8.2.1-binary/bin/ghc" -hisuf hi -osuf  o -hcsuf hc -static  -H32m -O -Wall  -Iincludes -Iincludes/dist -Iincludes/dist-derivedconstants/header -Iincludes/dist-ghcconstants/header -package-db libraries/bootstrapping.conf  -this-unit-id ghc-8.2.2 -hide-all-packages -i -icompiler/backpack -icompiler/basicTypes -icompiler/cmm -icompiler/codeGen -icompiler/coreSyn -icompiler/deSugar -icompiler/ghci -icompiler/hsSyn -icompiler/iface -icompiler/llvmGen -icompiler/main -icompiler/nativeGen -icompiler/parser -icompiler/prelude -icompiler/profiling -icompiler/rename -icompiler/simplCore -icompiler/simplStg -icompiler/specialise -icompiler/stgSyn -icompiler/stranal -icompiler/typecheck -icompiler/types -icompiler/utils -icompiler/vectorise -icompiler/stage1/build -Icompiler/stage1/build -icompiler/stage1/build/./autogen -Icompiler/stage1/build/./autogen -Icompiler/. -Icompiler/parser -Icompiler/utils -Icompiler/stage1    -optP-include -optPcompiler/stage1/build/./autogen/cabal_macros.h -package-id base-4.10.0.0 -package-id deepseq-1.4.3.0 -package-id directory-1.3.0.2 -package-id process-1.6.1.0 -package-id bytestring-0.10.8.2 -package-id binary-0.8.5.1 -package-id time-1.8.0.2 -package-id containers-0.5.10.2 -package-id array-0.5.2.0 -package-id filepath-1.4.1.2 -package-id template-haskell-2.12.0.0 -package-id hpc-0.6.0.3 -package-id transformers-0.5.2.0 -package-id ghc-boot-8.2.2 -package-id ghc-boot-th-8.2.2 -package-id ghci-8.2.2 -package-id hoopl-3.10.2.2 -package-id unix-2.7.2.2 -package-id terminfo-0.4.1.0 -Wall -fno-warn-name-shadowing -this-unit-id ghc -XHaskell2010 -DSTAGE=1 -Rghc-timing   -no-user-package-db -rtsopts       -odir compiler/stage1/build -hidir compiler/stage1/build -stubdir compiler/stage1/build    -c compiler/cmm/CmmSink.hs -o compiler/stage1/build/CmmSink.o
/nix/store/zx62zsywigqgq92q1ci4p4c2zlr8blra-ghc-8.2.1-binary/lib/ghc-8.2.1/bin/ghc: /nix/store/iclw0ry5bvhjxbmbb1hdphb6qmmyqswf-ncurses-6.1-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/zx62zsywigqgq92q1ci4p4c2zlr8blra-ghc-8.2.1-binary/lib/ghc-8.2.1/bin/../haskeline-0.7.4.0/libHShaskeline-0.7.4.0-ghc8.2.1.so)
/nix/store/zx62zsywigqgq92q1ci4p4c2zlr8blra-ghc-8.2.1-binary/lib/ghc-8.2.1/bin/ghc: /nix/store/iclw0ry5bvhjxbmbb1hdphb6qmmyqswf-ncurses-6.1-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/zx62zsywigqgq92q1ci4p4c2zlr8blra-ghc-8.2.1-binary/lib/ghc-8.2.1/bin/../ghc-8.2.1/libHSghc-8.2.1-ghc8.2.1.so)
/nix/store/zx62zsywigqgq92q1ci4p4c2zlr8blra-ghc-8.2.1-binary/lib/ghc-8.2.1/bin/ghc: /nix/store/iclw0ry5bvhjxbmbb1hdphb6qmmyqswf-ncurses-6.1-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/zx62zsywigqgq92q1ci4p4c2zlr8blra-ghc-8.2.1-binary/lib/ghc-8.2.1/bin/../terminfo-0.4.1.0/libHSterminfo-0.4.1.0-ghc8.2.1.so)
<<ghc: 380015656 bytes, 67 GCs, 13926725/33608048 avg/max bytes residency (6 samples), 74M in use, 0.003 INIT (0.003 elapsed), 1.345 MUT (2.612 elapsed), 0.941 GC (1.045 elapsed) :ghc>>
<<ghc: 1802543712 bytes, 236 GCs, 23457213/69795320 avg/max bytes residency (8 samples), 151M in use, 0.001 INIT (0.002 elapsed), 6.197 MUT (13.203 elapsed), 2.046 GC (2.294 elapsed) :ghc>>
building of '/nix/store/5lgn8n3j2k6j7ag1v74r9szlzr4qj700-ghc-8.2.2.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/5lgn8n3j2k6j7ag1v74r9szlzr4qj700-ghc-8.2.2.drv', '/nix/store/x3r5c5vwqs3yjvd40df7jjis60v3rmkd-ghc-8.4.1.drv' failed
```
