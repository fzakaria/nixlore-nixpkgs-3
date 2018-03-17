From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkitgtk: 2.18 -> 2.20
Date: Sat, 17 Mar 2018 00:44:44 +0000
Message-ID: <37050.c373880370@nixpkgs.nixlore.dev>
In-Reply-To: <37050@nixpkgs.nixlore.dev>
References: <37050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37050#issuecomment-373880370
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to build this (this exact commit, and on top of master). The error:
```
[ 25%] Building CXX object Source/JavaScriptCore/CMakeFiles/LLIntOffsetsExtractor.dir/llint/LLIntOffsetsExtractor.cpp.o
In file included from /build/webkitgtk-2.20.0/Source/JavaScriptCore/heap/HeapFinalizerCallback.h:28:0,
                 from /build/webkitgtk-2.20.0/Source/JavaScriptCore/heap/Heap.h:33,
                 from /build/webkitgtk-2.20.0/Source/JavaScriptCore/heap/DeferGC.h:29,
                 from /build/webkitgtk-2.20.0/Source/JavaScriptCore/runtime/ConcurrentJSLock.h:28,
                 from /build/webkitgtk-2.20.0/Source/JavaScriptCore/bytecode/ArrayProfile.h:28,
                 from /build/webkitgtk-2.20.0/Source/JavaScriptCore/llint/LLIntOffsetsExtractor.cpp:28:
/build/webkitgtk-2.20.0/Source/JavaScriptCore/API/JSHeapFinalizerPrivate.h:29:41: fatal error: JavaScriptCore/JSContextRef.h: No such file or directory
 #include <JavaScriptCore/JSContextRef.h>
                                         ^
```
Full log from hydra: https://nix-cache.s3.amazonaws.com/log/xfy72vycyzrb0rg39s32gq92dmdbkprv-webkitgtk-2.20.0.drv
