From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding (Haskell) packages repeatedly is surprising and non-modular
Date: Thu, 25 May 2017 17:54:08 +0000
Message-ID: <25887.c304077409@nixpkgs.nixlore.dev>
In-Reply-To: <25887@nixpkgs.nixlore.dev>
References: <25887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25887#issuecomment-304077409
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do that with `extend`.

    let hs-0 = (import <nixpkgs> {}).haskellPackages;
        hs-1 = hs-0.extend (self: super: { x = 42; });
        hs-2 = hs-1.extend (self: super: { y = super.x; });
    in hs-2.y

It is not surprising if it is clear what `override` does and where `overrides` comes from. `override` overrides function arguments. But it doesn't give you the previous set of arguments as as an argument like e.g. `overrideAttrs` does (not that you could use that instead). So you can only keep an argument in place or replace it completely. If `override` would provide you with the previous set of arguments, this would work:

    hs-0.override (oldArgs: { overrides =
      composeExtensions (self: super: { y = super.x })
        (oldArgs.overrides or (self: super: {});
    })

Theoretically `override` could work behind the scenes to consume and accumulate the `overrides` arguments. But despite the similar names those are two independent mechanisms. The `overrides` argument is haskell specific, it is declared in `haskell-modules/default.nix`. The `override` attribute is the result of wrapping a function call into `callPackage` which in turn wraps it into `makeOverrideable`. That happens in `all-packages.nix`.
To complete the saga, the `extend` attribute I suggested exists because all haskell package sets are wrapped with `makeExtensible` also in `haskell-modules/default.nix`.

**EDIT:**
`override` works with functions as well as attribute sets, so what is said above, that it couldn't give the old arguments, is false. The example in question could be written like this:
```haskell
let lib = (import <nixpkgs> {}).lib;
    hs-0 = (import <nixpkgs> {}).haskellPackages;
    hs-2 =
      (hs-0.override (oldArgs: { overrides =
        lib.composeExtensions
          (lib.composeExtensions
            (oldArgs.overrides or (self: super: {}))
            (self: super: { x = 42; }))
          (self: super: { y = super.x; });}));
in hs-2.y
```
This even seems to be the recommended way to do it, please see the discussion linked further down the thread.
