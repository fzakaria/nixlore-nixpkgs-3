From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk-2.20: build broken on hydra
Date: Thu, 29 Mar 2018 17:24:50 +0000
Message-ID: <37878.c377309890@nixpkgs.nixlore.dev>
In-Reply-To: <37878@nixpkgs.nixlore.dev>
References: <37878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37878#issuecomment-377309890
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got the issue when doing a nixos-rebuild on my 2-core laptop, but it succeeded on the same laptop when using nix-build, which means that all cores are available for just webkitgtk.

This is the error message I got:
```

builder for '/nix/store/5a00rqavnjk83naq1h6mgmbdgc1v1f0r-webkitgtk-2.20.0.drv' failed with exit code 1; last 10 log lines:
                   from ../Source/JavaScriptCore/heap/Heap.h:33,
                   from ../Source/JavaScriptCore/heap/DeferGC.h:29,
                   from ../Source/JavaScriptCore/runtime/ConcurrentJSLock.h:28,
                   from ../Source/JavaScriptCore/bytecode/ArrayProfile.h:28,
                   from ../Source/JavaScriptCore/llint/LLIntOffsetsExtractor.cpp:28:
  ../Source/JavaScriptCore/API/JSHeapFinalizerPrivate.h:29:41: fatal error: JavaScriptCore/JSContextRef.h: No such file or directory
   #include <JavaScriptCore/JSContextRef.h>
                                           ^
  compilation terminated.
ninja: build stopped: subcommand failed.
```
