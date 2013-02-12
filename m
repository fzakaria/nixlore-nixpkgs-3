From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove runtime dependency on gcc from ghc
Date: Tue, 12 Feb 2013 15:10:48 +0000
Message-ID: <311.c13436589@nixpkgs.nixlore.dev>
In-Reply-To: <311@nixpkgs.nixlore.dev>
References: <311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311#issuecomment-13436589
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure that GHC would find `gcc` in $PATH. It does work when the C compiler of choice is overridden on the command line:

```
$ ghc -pgmcgcc -v -c test.c 
Glasgow Haskell Compiler, Version 7.6.2, stage 2 booted by GHC version 7.0.4
[...]
Created temporary directory: /tmp/ghc12776_0
*** C Compiler:
'gcc' '-x' 'c' 'test.c' '-o' '/tmp/ghc12776_0/ghc12776_0.s' '-Wimplicit' '-S' '-O' '-D__GLASGOW_HASKELL__=706' '-DTABLES_NEXT_TO_CODE' '-I' '/nix/store/cfqf3ax19ncamngv925c6rl6z2bxlj8b-ghc-7.6.2/lib/ghc-7.6.2/base-4.6.0.1/include' '-I' '/nix/store/a9jvlnrva7vr1szbg6shpw6nr5xz898p-gmp-5.0.5/include' '-I' '/nix/store/cfqf3ax19ncamngv925c6rl6z2bxlj8b-ghc-7.6.2/lib/ghc-7.6.2/include'
*** Assembler:
'/nix/store/xl3kqxs68gzs4h309wjyd32im9n6cnyr-gcc-wrapper-4.6.3/bin/gcc' '-fno-stack-protector' '-Wl,--hash-size=31' '-Wl,--reduce-memory-overheads' '-c' '/tmp/ghc12776_0/ghc12776_0.s' '-o' 'test.o'
*** Deleting temp files:
Deleting: /tmp/ghc12776_0/ghc12776_0.s
*** Deleting temp dirs:
Deleting: /tmp/ghc12776_0
```

I'm not sure, though, why GHC should be decoupled from GCC? What is the advantage?
