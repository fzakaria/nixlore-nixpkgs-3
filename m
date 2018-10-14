From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Fix gi-glib, gi-cairo and gi-xlib for 8.2
Date: Sun, 14 Oct 2018 19:48:57 +0000
Message-ID: <46767.c429656513@nixpkgs.nixlore.dev>
In-Reply-To: <46767@nixpkgs.nixlore.dev>
References: <46767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46767#issuecomment-429656513
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the authors have [a problem](https://ghc.haskell.org/trac/ghc/ticket/14382) with haskell-gi-overloading-1.0 on GHC 8.2. From the gi-glib cabal file:

```
      -- https://ghc.haskell.org/trac/ghc/ticket/14382
      if impl(ghc == 8.2.*)
              build-depends: haskell-gi-overloading == 0.0
```

Should we just unilaterally set `haskell-gi-overloading` to 0.0 for GHC 8.2.2?
