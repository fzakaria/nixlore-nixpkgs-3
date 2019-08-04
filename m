From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sun, 04 Aug 2019 12:58:50 +0000
Message-ID: <43795.c518001908@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-518001908
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ] The `Cabal` [`--ld-option` GHC passthrough](https://github.com/haskell/cabal/pull/5451) feature is available in nixpkgs
>     * This makes it possible to pass static-linking related linker options (such as linking in `.a` files) only at the linker stage
>     * [ ]  a `Cabal` release is available that includes it
>       * [ ]  the [upstream PR](https://github.com/haskell/cabal/pull/5451) has been merged

I've done another push for this at https://github.com/haskell/cabal/pull/5451#issuecomment-518001240.

I hope it gets merged soon and also picked on the `3.0` branch so that starting with GHC 8.8 `static-haskell-nix` need to provide no Cabal patches (which are extremely fiddly).

---

Also, as written there, Cabal doesn't help with the fact that `-optl` flags appear before the

```
-lHStext-1.2.3.1
-lHSbinary-0.8.6.0
-lHScontainers-0.6.0.1
```

flags that GHC adds at the very end.

If we want to change that, we probably have to do that in GHC itself to get rid of the `-Wl,--start-group` "hack" that I have to use in `static-haskell-nix` to make sure the relevant `-l` fags are at the end.
