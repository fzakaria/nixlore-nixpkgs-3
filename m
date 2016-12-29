From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: statically linked GHC libraries on darwin still depend on haskell libraries
Date: Thu, 29 Dec 2016 15:12:54 +0000
Message-ID: <21200.c269643633@nixpkgs.nixlore.dev>
In-Reply-To: <21200@nixpkgs.nixlore.dev>
References: <21200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21200#issuecomment-269643633
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar https://github.com/NixOS/nixpkgs/commit/64ec4dd87bf7b211773541fa350ef2f56b9c658f#diff-360bed088faac7580cee137eeffb39e0L20

Presumably all the other lines with isCross are also evaluating not as expected in this case, but that one alone gets me binaries with ghc libraries statically linked. Stack fails to build with it fixed, but other things, ghc-mod as my prior example, build as expected by forcing it to false or removing !isCross.

The stack build error with it set to false (only thing that seems to fail to build I have hit yet):
```
[  1 of 121] Compiling Text.PrettyPrint.Leijen.Extended ( src/Text/PrettyPrint/Leijen/Extended.hs, dist/build/Text/PrettyPrint/Leijen/Extended.o )
[  2 of 121] Compiling Stack.Ghci.Script ( src/Stack/Ghci/Script.hs, dist/build/Stack/Ghci/Script.o )
[  3 of 121] Compiling Stack.FileWatch  ( src/Stack/FileWatch.hs, dist/build/Stack/FileWatch.o )
[  4 of 121] Compiling System.Process.PagerEditor ( src/System/Process/PagerEditor.hs, dist/build/System/Process/PagerEditor.o )
[  5 of 121] Compiling System.Process.Log ( src/System/Process/Log.hs, dist/build/System/Process/Log.o )
[  6 of 121] Compiling Paths_stack      ( dist/build/autogen/Paths_stack.hs, dist/build/Paths_stack.o )
[  7 of 121] Compiling Path.Find        ( src/Path/Find.hs, dist/build/Path/Find.o )
[  8 of 121] Compiling Path.Extra       ( src/Path/Extra.hs, dist/build/Path/Extra.o )
[  9 of 121] Compiling System.Process.Read ( src/System/Process/Read.hs, dist/build/System/Process/Read.o )
ghc: panic! (the 'impossible' happened)
  (GHC version 8.0.1 for x86_64-apple-darwin):
	Loading temp shared object failed: dlopen(/private/var/folders/_r/lyjgk4qd501fhnw2n416kygw0000gn/T/nix-build-stack-1.3.0.drv-0/ghc12706_0/libghc_73.dylib, 5): no suitable image found.  Did find:
	/private/var/folders/_r/lyjgk4qd501fhnw2n416kygw0000gn/T/nix-build-stack-1.3.0.drv-0/ghc12706_0/libghc_73.dylib: malformed mach-o: load commands size (40216) > 32768

Please report this as a GHC bug:  http://www.haskell.org/ghc/reportabug

builder for ‘/nix/store/j9amrhc69z4hn1rbk6x4b3csf58f9b9y-stack-1.3.0.drv’ failed with exit code 1
error: build of ‘/nix/store/j9amrhc69z4hn1rbk6x4b3csf58f9b9y-stack-1.3.0.drv’ failed
```

The libghc dylib name looks suspicious for 8.0.1, so have to negate its not my setup somehow.
