From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Thu, 21 Dec 2017 18:58:38 +0000
Message-ID: <32629.rc158353008@nixpkgs.nixlore.dev>
In-Reply-To: <32629.patch.35c51fdba38f@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev> <32629.patch.35c51fdba38f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629#discussion_r158353008
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -45,7 +45,7 @@ let
>        let hlib = haskell.lib;
>            elmRelease = import ./packages/release.nix { inherit (self) callPackage; };
>            elmPkgs' = elmRelease.packages;
> -          elmPkgs = elmPkgs' // {
> +          elmPkgs = lib.mapAttrs (name: value: hlib.disableSharedExecutables value) (elmPkgs' // {

Is this correct? I'm not a user of the elm packages, but this line looks wrong to me: it only disable shared executables for "outside" users of the elm packages, but if any package in the elmPkgs set depends on another one, it will get the shared executable version (b.c. the fixpoint set isn't changed. the modification is applied after the fixpoint).

For example, if we had this situtation:

```
elmPkgs = lib.mapAttrs lib.mapAttrs (name: value: hlib.disableSharedExecutables value) ({
  elm-exe-a = ... derivation depending on self.elm-exe-b
  elm-exe-b = ... some executable ...
})
```

then `elm-exe-a` will get the shared version of `elm-exe-b`, but `elmPkgs.elm-exe-b` will refer to the non-shared version. Maybe it does not matter in this case though because no elm package depends on executables from another one? Or is it actually meant to be only for the "outside"? (why?)
