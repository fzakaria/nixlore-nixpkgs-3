From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stress-ng: 0.06.14 -> 0.09.46
Date: Sat, 17 Nov 2018 18:04:33 +0000
Message-ID: <50506.c439635963@nixpkgs.nixlore.dev>
In-Reply-To: <50506@nixpkgs.nixlore.dev>
References: <50506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50506#issuecomment-439635963
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference, this is the Darwin failure:
```log
shim.c:276:9: warning: implicit declaration of function 'getentropy' is invalid in C99 [-Wimplicit-function-declaration]
        return getentropy(buff, buflen);
               ^
1 warning generated.
[...]
LD stress-ng
Undefined symbols for architecture x86_64:
  "_getentropy", referenced from:
      _shim_getrandom in shim.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
````

It seems similar to [this Python issue](https://bugs.python.org/issue28676) but `stress-ng.h` already contains :
```c
#if defined(__APPLE__)
#include <sys/random.h>
#endif
```
Don't know much about Darwin so for now I'll just revert to marking this package Linux-only.
