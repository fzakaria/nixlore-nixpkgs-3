From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris won't find libgmp when linking compiled binaries
Date: Fri, 26 May 2017 01:53:57 +0000
Message-ID: <10450.c304170117@nixpkgs.nixlore.dev>
In-Reply-To: <10450@nixpkgs.nixlore.dev>
References: <10450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10450#issuecomment-304170117
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this very same issue when trying Idris - how can we proceed here? Is there some sort of quickfix that I could apply?

```
» idris Hello.idr -o hello                                                                            130 ↵ 
/nix/store/9kxhc2f3j5lcyh00zcrifvfly33n5m4r-binutils-2.27/bin/ld: cannot find -lgmp                                                            
collect2: error: ld returned 1 exit status                                                                                                     
FAILURE: "gcc" ["-O2","-fwrapv","-fno-strict-overflow","-DHAS_PTHREAD","-DIDRIS_ENABLE_STATS","-I.","/tmp/idris1957747793424238335.c","-L/nix/s
tore/56rjpjhbiasr7ad47n8sy8ldp2gck79c-idris-1.0/share/x86_64-linux-ghc-8.0.2/idris-1.0/rts/","-lidris_rts","-lgmp","-lpthread","-I/nix/store/56
rjpjhbiasr7ad47n8sy8ldp2gck79c-idris-1.0/share/x86_64-linux-ghc-8.0.2/idris-1.0/rts/","-lm","-I.","-I.","-I/nix/store/56rjpjhbiasr7ad47n8sy8ldp
2gck79c-idris-1.0/share/x86_64-linux-ghc-8.0.2/idris-1.0/libs/prelude","-I/nix/store/56rjpjhbiasr7ad47n8sy8ldp2gck79c-idris-1.0/share/x86_64-li
nux-ghc-8.0.2/idris-1.0/libs/base","-o","hello"]                 
```
