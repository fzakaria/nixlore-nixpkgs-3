From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove runtime dependency on gcc from ghc
Date: Tue, 12 Feb 2013 14:51:00 +0000
Message-ID: <311.c13435609@nixpkgs.nixlore.dev>
In-Reply-To: <311@nixpkgs.nixlore.dev>
References: <311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311#issuecomment-13435609
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is at least one more use case in which that setting is required, i.e. when GHC is used to compile a C language module:

```
$ cat test.c 
float square(float i)
{
  return i*i;
}

$ ghc -v -c test.c 
Glasgow Haskell Compiler, Version 7.6.2, stage 2 booted by GHC version 7.0.4
[...]
Created temporary directory: /tmp/ghc9347_0
*** C Compiler:
'/nix/store/xl3kqxs68gzs4h309wjyd32im9n6cnyr-gcc-wrapper-4.6.3/bin/gcc' '-fno-stack-protector' '-Wl,--hash-size=31' '-Wl,--reduce-memory-overheads' '-x' 'c' 'test.c' '-o' '/tmp/ghc9347_0/ghc9347_0.s' '-Wimplicit' '-S' '-O' '-D__GLASGOW_HASKELL__=706' '-DTABLES_NEXT_TO_CODE' '-I' '/nix/store/cfqf3ax19ncamngv925c6rl6z2bxlj8b-ghc-7.6.2/lib/ghc-7.6.2/base-4.6.0.1/include' '-I' '/nix/store/a9jvlnrva7vr1szbg6shpw6nr5xz898p-gmp-5.0.5/include' '-I' '/nix/store/cfqf3ax19ncamngv925c6rl6z2bxlj8b-ghc-7.6.2/lib/ghc-7.6.2/include'
*** Assembler:
'/nix/store/xl3kqxs68gzs4h309wjyd32im9n6cnyr-gcc-wrapper-4.6.3/bin/gcc' '-fno-stack-protector' '-Wl,--hash-size=31' '-Wl,--reduce-memory-overheads' '-c' '/tmp/ghc9347_0/ghc9347_0.s' '-o' 'test.o'
*** Deleting temp files:
Deleting: /tmp/ghc9347_0/ghc9347_0.s
*** Deleting temp dirs:
Deleting: /tmp/ghc9347_0
```
