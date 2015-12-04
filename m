From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Swift
Date: Fri, 04 Dec 2015 20:39:19 +0000
Message-ID: <11463.c162075873@nixpkgs.nixlore.dev>
In-Reply-To: <11463@nixpkgs.nixlore.dev>
References: <11463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11463#issuecomment-162075873
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm strange, I fixed up the map file. but it seems like the swift compiler still isn't picking up the lib path:
```
+ /nix/store/0hxhy52fynrik1myrxg4h6l16a27h146-cmake-3.3.2/bin/cmake --build /home/jb55/dev/swift/Ninja-DebugAssert/swift-linux-x86_64 -- all swift-stdlib-linux-x86_64
[2/15] Compiling /home/jb55/dev/swift/Ninja-DebugAssert/swift-linux-x86_64/stdlib/public/Glibc/linux/x86_64/Glibc.o
FAILED: cd /home/jb55/dev/swift/Ninja-DebugAssert/swift-linux-x86_64/stdlib/public/Glibc && /nix/store/0hxhy52fynrik1myrxg4h6l16a27h146-cmake-3.3.2/bin/cmake -E make_directory /home/jb55/dev/swift/Ninja-DebugAssert/swift-linux-x86_64/stdlib/public/Glibc/linux/x86_64 && /nix/store/0hxhy52fynrik1myrxg4h6l16a27h146-cmake-3.3.2/bin/cmake -E make_directory /home/jb55/dev/swift/Ninja-DebugAssert/swift-linux-x86_64/./lib/swift/linux/x86_64 && /home/jb55/dev/swift/swift/utils/line-directive /home/jb55/dev/swift/swift/stdlib/public/Glibc/Glibc.swift -- /home/jb55/dev/swift/Ninja-DebugAssert/swift-linux-x86_64/./bin/swiftc -c -sdk / -target x86_64-unknown-linux-gnu -Onone -g -D INTERNAL_CHECKS_ENABLED -I /home/jb55/dev/swift/Ninja-DebugAssert/swift-linux-x86_64/./lib/swift/linux/x86_64 -module-cache-path /home/jb55/dev/swift/Ninja-DebugAssert/swift-linux-x86_64/./clang-module-cache -no-link-objc-runtime -autolink-force-load -module-link-name swiftGlibc -force-single-frontend-invocation -parse-as-library -emit-module -emit-module-path /home/jb55/dev/swift/Ninja-DebugAssert/swift-linux-x86_64/./lib/swift/linux/x86_64/Glibc.swiftmodule -o /home/jb55/dev/swift/Ninja-DebugAssert/swift-linux-x86_64/stdlib/public/Glibc/linux/x86_64/Glibc.o /home/jb55/dev/swift/swift/stdlib/public/Glibc/Glibc.swift
<module-includes>:1:10: note: in file included from <module-includes>:1:
#include "/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/include/complex.h"
         ^
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/include/complex.h:25:10: error: 'features.h' file not found with <angled> include; use "quotes" instead
#include <features.h>
         ^
<module-includes>:1:10: note: in file included from <module-includes>:1:
#include "/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/include/complex.h"
         ^
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/include/complex.h:25:10: note: in file included from /nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/include/complex.h:25:
#include <features.h>
         ^
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/include/features.h:343:10: error: 'stdc-predef.h' file not found with <angled> include; use "quotes" instead
#include <stdc-predef.h>
         ^
<module-includes>:1:10: note: in file included from <module-includes>:1:
#include "/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/include/complex.h"
         ^
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/include/complex.h:25:10: note: in file included from /nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/include/complex.h:25:
#include <features.h>
         ^
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/include/features.h:365:12: error: 'sys/cdefs.h' file not found with <angled> include; use "quotes" instead
#  include <sys/cdefs.h>
           ^
<module-includes>:1:10: note: in file included from <module-includes>:1:
#include "/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/include/complex.h"
         ^
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/include/complex.h:25:10: note: in file included from /nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/include/complex.h:25:
#include <features.h>
         ^
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/include/features.h:365:12: note: in file included from /nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/include/features.h:365:
#  include <sys/cdefs.h>
           ^
/nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/include/sys/cdefs.h:402:10: error: 'bits/wordsize.h' file not found
#include <bits/wordsize.h>
         ^
/home/jb55/dev/swift/swift/stdlib/public/Glibc/Glibc.swift:13:19: error: could not build Objective-C module 'SwiftGlibc'
@_exported import SwiftGlibc // Clang module
                  ^
ninja: build stopped: subcommand failed.
./utils/build-script: command terminated with a non-zero exit status 1, aborting
```
will have to look into swift C include paths...
