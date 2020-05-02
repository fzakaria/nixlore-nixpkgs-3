From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages: failed to create OS thread: Cannot allocate memory
Date: Sat, 02 May 2020 07:11:45 +0000
Message-ID: <86496.c622771322@nixpkgs.nixlore.dev>
In-Reply-To: <86496@nixpkgs.nixlore.dev>
References: <86496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86496#issuecomment-622771322
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Ah, I see the problem.

GHC does something where it allocates like 1TB of virtual memory in order to speed up garbage collection.  It looks like you've already found some links talking about it.

Here are a few more:

- https://gitlab.haskell.org/ghc/ghc/issues/14192
- https://downloads.haskell.org/~ghc/8.0.1/docs/html/users_guide/8.0.1-notes.html#runtime-system
- https://gitlab.haskell.org/ghc/ghc/issues/14193

It doesn't look like there is a runtime flag to turn off this behavior, but it is supposed to go away with `disableLargeAddressSpace`.  Does that end up not working for you?

Above, you have the following expression:

```nix
  hedgehog_ghc865_disableLargeAddressSpace = (haskell.packages.ghc865.override {
    overrides = self: super: {
      ghc = super.ghc.override { disableLargeAddressSpace = true; };

      hedgehog = super.hedgehog.overrideAttrs (_: {
        preCheck = "ulimit -v 8388608"; # limit vram to 8gb
      });
    };
  }).hedgehog;
```

However, I'm not sure something like this should work.

I think you might have to override something like `haskell.compiler.ghc865` instead of `haskell.packages.ghc865.ghc`.  If you can't figure this out, let me know and I will take a look at it.
