From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskell-packages: bring hoogle and haddock to the masses
Date: Tue, 18 Aug 2015 20:18:09 +0000
Message-ID: <9327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9327
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this, using `ghcWithHoogle` instead of `ghcWithPackages` does everything you'd expect it to do, and generates documentation indexes for all the packages.

When combined with the first patch from #9326 directing a browser of your choice to `/run/current-system/sw/share/doc/hoogle/index.html` brings up a module index (like https://downloads.haskell.org/~ghc/latest/docs/html/libraries/index.html) for all installed packages.

Also try adding this to `~/.ghc/ghci.conf`:

```
:def hoogle \s -> return $ ":! hoogle search -cl --count=15 \"" ++ s ++ "\""
:def doc \s -> return $ ":! hoogle search -cl --info \"" ++ s ++ "\""
```

and then in `ghci`:

```
:hoogle a -> a
:doc a -> a
```

or maybe run

```
hoogle server -p 8080
```

and then navigate to `http://localhost:8080/`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9327
base-commit: 7e80417fa84d762ccd6b79c92482469973e7a62f
