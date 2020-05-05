From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Tue, 05 May 2020 16:24:09 +0000
Message-ID: <86376.rc420239323@nixpkgs.nixlore.dev>
In-Reply-To: <86376.patch.a0ddea1d6a9f@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.patch.a0ddea1d6a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r420239323
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -225,5 +231,8 @@ let
>    });
>  in if disabled then
>    throw "${package.name} not supported for go ${go.meta.branch}"
> +else if modSha256 != null then
> +  lib.warn "modSha256 is deprecated, use vendorSha256 instead" (
> +    import ./old.nix { go=go; cacert=cacert; git=git; lib=lib; removeReferencesTo=removeReferencesTo; stdenv=stdenv; } args')

```suggestion
    import ./old.nix { inherit go cacert git lib removeReferencesTo stdenv; } args')
```
