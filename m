From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use shared atlas in liblapack for hmatrix
Date: Tue, 12 Aug 2014 00:32:16 +0000
Message-ID: <3547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3547
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following test program:

``` haskell
{-# LANGUAGE TemplateHaskell #-}

import Language.Haskell.TH
import Numeric.GSL

$(do
  runIO $ setErrorHandlerOff
  return []
  )

main = return ()
```

I get the following compilation error only with NixOS GHC:

```
...
Loading package hmatrix-0.15.2.1 ... 

GHCi runtime linker: fatal error: I found a duplicate definition for symbol
   __x86.get_pc_thunk.bx
whilst processing object file
   /nix/store/y6fxny6iwhb8apxf5sfgqx4f4mzk692b-liblapack-3.4.1/lib/liblapack.a
This could be caused by:
   * Loading two different object files which export the same symbol
   * Specifying the same object file twice on the GHCi command line
   * An incorrect `package.conf' entry, causing some object to be
     loaded twice.
GHCi cannot safely continue in this situation.  Exiting now.  Sorry.
```

This is because of the GHC 7.8 dynamic by default change interacting with template haskell and the fact that it tries to use liblapack.a instead of liblapack.so.  Forcing liblapack.so fixes the issue for me.

Please note that Debian/Ubuntu also uses liblapack.so for hmatrix, not liblapack.a.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3547
base-commit: c346d2264796663fd972ee4cb6a188dd32cbf7e3
