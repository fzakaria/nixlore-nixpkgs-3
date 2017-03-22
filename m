From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: statically linked GHC libraries on darwin still depend on haskell libraries
Date: Wed, 22 Mar 2017 09:40:19 +0000
Message-ID: <21200.c288345915@nixpkgs.nixlore.dev>
In-Reply-To: <21200@nixpkgs.nixlore.dev>
References: <21200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21200#issuecomment-288345915
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back to the issue, this is clearly a bug somewhere. Same problem with `purescript`, which should be built with static haskell libraries.

The whole closure is 3GB, including haskell dependencies.
```
$ otool -L /nix/store/djlilwh82n6qachy184406c18qag7bdq-purescript-0.10.7/bin/psci

/nix/store/djlilwh82n6qachy184406c18qag7bdq-purescript-0.10.7/bin/psci:
        /nix/store/ncc1wn41rawn8k8v1pa4gcyj4n3mlazn-zlib-1.2.11/lib/libz.dylib (compatibility version 1.0.0, current version 1.2.11)
        /nix/store/il826qrrls32gjnmcqjlmhxxhrcy5lgz-Libsystem-osx-10.11.6/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1226.10.1)
        /nix/store/nwxk93kcnlby666wjngr6wfmcxn71pk8-ncurses-5.9/lib/libncursesw.5.dylib (compatibility version 5.0.0, current version 5.0.0)
        /nix/store/g734ixf6p1d0s5afsrfg9h1x8b274y46-libiconv-osx-10.11.6/lib/libiconv.dylib (compatibility version 7.0.0, current version 7.0.0)
        /nix/store/ysf9dgxj6qak2wl67b31jn0bbijxqlqg-gmp-6.1.1/lib/libgmp.10.dylib (compatibility version 14.0.0, current version 14.1.0)
        /System/Library/Frameworks/Cocoa.framework/Versions/A/Cocoa (compatibility version 1.0.0, current version 22.0.0)
        /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 1255.1.0)
```
It's linked correctly, as expected, just system libs.

Let's inspect Nix runtime graph:
```
$ nix-store -q --graph /nix/store/djlilwh82n6qachy184406c18qag7bdq-purescript-0.10.7 | grep purescript
"/nix/store/djlilwh82n6qachy184406c18qag7bdq-purescript-0.10.7" [label = "purescript-0.10.7", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/g734ixf6p1d0s5afsrfg9h1x8b274y46-libiconv-osx-10.11.6" -> "/nix/store/djlilwh82n6qachy184406c18qag7bdq-purescript-0.10.7" [color = "black"];
"/nix/store/il826qrrls32gjnmcqjlmhxxhrcy5lgz-Libsystem-osx-10.11.6" -> "/nix/store/djlilwh82n6qachy184406c18qag7bdq-purescript-0.10.7" [color = "red"];
"/nix/store/ncc1wn41rawn8k8v1pa4gcyj4n3mlazn-zlib-1.2.11" -> "/nix/store/djlilwh82n6qachy184406c18qag7bdq-purescript-0.10.7" [color = "green"];
"/nix/store/nwxk93kcnlby666wjngr6wfmcxn71pk8-ncurses-5.9" -> "/nix/store/djlilwh82n6qachy184406c18qag7bdq-purescript-0.10.7" [color = "blue"];
"/nix/store/wgb1mi4dwmpalsbrln3qjx6klx3y0d64-warp-3.2.11.1" -> "/nix/store/djlilwh82n6qachy184406c18qag7bdq-purescript-0.10.7" [color = "magenta"];
"/nix/store/wjcrp83pyv9d8rcx6afxwrkqbbddjhvv-SecurityTool-55115" -> "/nix/store/djlilwh82n6qachy184406c18qag7bdq-purescript-0.10.7" [color = "burlywood"];
"/nix/store/ysf9dgxj6qak2wl67b31jn0bbijxqlqg-gmp-6.1.1" -> "/nix/store/djlilwh82n6qachy184406c18qag7bdq-purescript-0.10.7" [color = "black"];
```
Aha, somehow it still depends on `warp`.
```
$ grep -R /nix/store/wgb1mi4dwmpalsbrln3qjx6klx3y0d64-warp-3.2.11.1 /nix/store/djlilwh82n6qachy184406c18qag7bdq-purescript-0.10.7
Binary file /nix/store/djlilwh82n6qachy184406c18qag7bdq-purescript-0.10.7/bin/psci matches
```
Binary references the `warp` package, this doesn't happen on Linux, but just macOS.

I tried using clang dead code elimination, but it fails to work:
```
1 of 2] Compiling Paths_purescript ( dist/build/autogen/Paths_purescript.hs, dist/build/psci/psci-t
mp/Paths_purescript.o )
[2 of 2] Compiling Main             ( psci/Main.hs, dist/build/psci/psci-tmp/Main.o )

<no location info>: error:
    <command line>: can't load .so/.DLL for: /private/var/folders/wd/pxddfzvn77s7kzmwryg8lx080000gq/
T/nix-build-purescript-0.10.7.drv-0/purescript-0.10.7/dist/build/libHSpurescript-0.10.7-K6ha0Q2gF7P4
tlJGxzjqAd-ghc8.0.2.dylib (dlopen(/private/var/folders/wd/pxddfzvn77s7kzmwryg8lx080000gq/T/nix-build
-purescript-0.10.7.drv-0/purescript-0.10.7/dist/build/libHSpurescript-0.10.7-K6ha0Q2gF7P4tlJGxzjqAd-
ghc8.0.2.dylib, 5): no suitable image found.  Did find:
        /private/var/folders/wd/pxddfzvn77s7kzmwryg8lx080000gq/T/nix-build-purescript-0.10.7.drv-0/p
urescript-0.10.7/dist/build/libHSpurescript-0.10.7-K6ha0Q2gF7P4tlJGxzjqAd-ghc8.0.2.dylib: malformed
mach-o: load commandssize (33216) > 32768)
builder for _/nix/store/mg26g3z9siq97k17hjhiib39f1y1pmll-purescript-0.10.7.drv_ failed with exit cod
e 1
error: build of _/nix/store/mg26g3z9siq97k17hjhiib39f1y1pmll-purescript-0.10.7.drv_ failed
```
