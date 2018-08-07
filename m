From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fix gi vte haskell pkg
Date: Tue, 07 Aug 2018 01:15:02 +0000
Message-ID: <44529.rc208072760@nixpkgs.nixlore.dev>
In-Reply-To: <44529.rc207938512@nixpkgs.nixlore.dev>
References: <44529@nixpkgs.nixlore.dev> <44529.rc207938512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44529#discussion_r208072760
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -150,6 +150,7 @@ self: super: builtins.intersectAttrs super {
>  
>    # Add necessary reference to gtk3 package
>    gi-dbusmenugtk3 = addPkgconfigDepend super.gi-dbusmenugtk3 pkgs.gtk3;
> +  gi-vte = addPkgconfigDepend (super.gi-vte.override { vte = pkgs.gnome3.vte; }) pkgs.gnome3.gtk;

@jtojnar I'm not super familiar with how `cabal2nix` works internally, but I'm wondering if that wouldn't actually solve the problem.

It looks like `cabal2nix` correctly figures out that the `vte-2.91` library should be pulled in as `gnome2.vte`.  The problem is that it should actually be `gnome3.vte`.

Looking around the `cabal2nix` code base, it appears that where I actually want to change is the [`resolveInNixpkgs`](https://github.com/NixOS/cabal2nix/blob/332046536e5175165924046e381d16cf0d8cf551/src/Distribution/Nixpkgs/Haskell/FromCabal.hs#L137-L141) function:

https://github.com/NixOS/cabal2nix/blob/332046536e5175165924046e381d16cf0d8cf551/src/Distribution/Nixpkgs/Haskell/FromCabal.hs#L137-L141

I think I should add a line here with a special case for `vte`:

```haskell
| i == "vte"                       = binding # (i, path # ["pkgs","gnome3","vte"])
```

How does this sound?
```
