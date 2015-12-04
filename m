From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Swift
Date: Fri, 04 Dec 2015 23:03:15 +0000
Message-ID: <11463.c162105719@nixpkgs.nixlore.dev>
In-Reply-To: <11463@nixpkgs.nixlore.dev>
References: <11463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11463#issuecomment-162105719
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix most of the errors by moving module definitions around in the `module.map` file:
```
<module-includes>:1:10: note: in file included from <module-includes>:1:
#include "/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/include/sys/cdefs.h"
         ^
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/include/sys/cdefs.h:23:11: error: 'features.h' file not found
# include <features.h>
          ^
/home/jb55/dev/swift/swift/stdlib/public/Glibc/Glibc.swift:13:19: error: could not build Objective-C module 'SwiftGlibc'
@_exported import SwiftGlibc // Clang module
                  ^
ninja: build stopped: subcommand failed.
./utils/build-script: command terminated with a non-zero exit status 1, aborting
```
but it seems that `feature.h` and `sys/cdefs.h` have a circular reference on each other, and I'm not sure how to represent that in the `module.map`. Which I also learned is a [Clang Module](http://clang.llvm.org/docs/Modules.html) file
