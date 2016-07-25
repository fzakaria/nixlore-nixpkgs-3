From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsnotify: build failure on Darwin
Date: Mon, 25 Jul 2016 00:05:01 +0000
Message-ID: <17243.c234811842@nixpkgs.nixlore.dev>
In-Reply-To: <17243@nixpkgs.nixlore.dev>
References: <17243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17243#issuecomment-234811842
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this in a local branch and now I'm having the problem with `stack` itself, as well.

```
Building stack-1.1.2...
Preprocessing library stack-1.1.2...
[ 1 of 87] Compiling Stack.FileWatch  ( src/Stack/FileWatch.hs, dist/build/Stack/FileWatch.o )
[ 2 of 87] Compiling System.Process.PagerEditor ( src/System/Process/PagerEditor.hs, dist/build/System/Process/PagerEditor.o )
[ 3 of 87] Compiling System.Process.Log ( src/System/Process/Log.hs, dist/build/System/Process/Log.o )
[ 4 of 87] Compiling System.Process.Read ( src/System/Process/Read.hs, dist/build/System/Process/Read.o )
ld: framework not found Cocoa
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
`cc' failed in phase `Linker'. (Exit code: 1)
builder for ‘/nix/store/lr641iyvglm1l9rw95mz49grnmll1ian-stack-1.1.2.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/x8i8s64d0lpvsiy0ij7hvayi5a3fx1gs-stack-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/x8i8s64d0lpvsiy0ij7hvayi5a3fx1gs-stack-env.drv’ failed
```

Seems there's some kind of transitive link failure going on as neither `fsnotify` nor `stack` depend on Cocoa explicitly; I believe it's just `hfsevents` that does.
