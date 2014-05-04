From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Executables built by GHC 7.8.2 need to have DYLD_LIBRARY_PATH set in a wrapper
Date: Sun, 04 May 2014 02:47:06 +0000
Message-ID: <2488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2488
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, cabal-bounds now has the following dylib reference:

```
Hermes:~ $ cabal-bounds
dyld: Library not loaded: @rpath/libHScabal-bounds-0.4.1-ghc7.8.2.dylib
  Referenced from: /Users/johnw/.nix-profile/bin/cabal-bounds
  Reason: image not found
Trace/BPT trap: 5
```

If I set `DYLD_LIBRARY_PATH` to point into the right directory in the Nix store, it works fine:

```
export DYLD_LIBRARY_PATH=/nix/store/pgrgcbs5g6d53zw0hmg1dm20ggbjcgm3-haskell-cabal-bounds-ghc7.8.2-0.4.1-shared/lib/ghc-7.8.2/cabal-bounds-0.4.1
hermes:~ $ cabal-bounds
No mode given and no default mode
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2488
