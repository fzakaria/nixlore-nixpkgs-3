From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: liquid haskell can't find module
Date: Fri, 22 May 2015 15:36:23 +0000
Message-ID: <7945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7945
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to use `liquidhaskell` on the following simple Haskell program:

``` haskell
import qualified Data.Text.Lazy as L

main = print $ L.unpack $ L.pack "test"
```

I am running into the following error:

```
$ liquid -v test.hs
LiquidHaskell Copyright 2009-14 Regents of the University of California. All Rights Reserved.

Warning: Couldn't do create temp directory: ./.liquid: createDirectory: already exists (File exists)
parseSpec: test.hs
paths = ["/home/wizeman/tmp","/nix/store/hnk52pzwmxbc37kmdph07bwngk46vv3g-haskell-liquidhaskell-0.3.1.0/share/x86_64-linux-ghc-7.8.4/liquidhaskell-0.3.1.0/include/"]

**** DONE:  annotate ***********************************************************


**** ERROR: Invalid Source *****************************************************


 test.hs:1:18-31: Error: GHC Error
     Could not find module ‘Data.Text.Lazy’
Perhaps you meant
  Data.Map.Lazy (from containers-0.5.5.1)
  Data.STRef.Lazy (from base)
Use -v to see a list of the files searched for.
```

... while simply using `ghc` works fine:

```
$ ghc test.hs
[1 of 1] Compiling Main             ( test.hs, test.o )
Linking test ...
./
```

Any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7945
