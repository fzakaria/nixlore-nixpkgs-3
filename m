From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of pandoc-placetable fails
Date: Fri, 15 Nov 2019 01:01:19 +0000
Message-ID: <73392.c554160373@nixpkgs.nixlore.dev>
In-Reply-To: <73392@nixpkgs.nixlore.dev>
References: <73392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73392#issuecomment-554160373
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@durgaBahadur Thanks for reporting this.

The problem here is that `pandoc-placetable` conditionally includes a dependency on `pandoc` when the `inlineMarkdown` flag is enabled:

https://github.com/mb21/pandoc-placetable/blob/5f9fea507b9f3cc3cde2a6d6706b1e65a00033d9/pandoc-placetable.cabal#L41-L42

Unfortunately `cabal2nix` is not smart enough to pick this up.

@durgaBahadur Could you send a PR to `cabal2nix` forcing `pandoc-placetable` to have a dependency on `pandoc`?

You should be able to add it this list:

https://github.com/NixOS/cabal2nix/blob/39f6c39f2a54fe97be07ea61cd127358283f903c/src/Distribution/Nixpkgs/Haskell/FromCabal/PostProcess.hs#L72

It should look something like this:

```haskell
(("pandoc-placetable", set (libraryDepends . haskell . contains (self "pandoc")) True)
```

I didn't actually try compiling this, so you may have to play around with it.

Also, there is the possibility that when you send the PR, @peti will tell you it should actually be solved differently.
```
