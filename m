From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Thu, 30 Apr 2020 09:12:41 +0000
Message-ID: <86376.rc417868712@nixpkgs.nixlore.dev>
In-Reply-To: <86376.patch.a0ddea1d6a9f@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.patch.a0ddea1d6a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r417868712
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -82,7 +84,7 @@ let
>  
>        # remove cached lookup results and tiles
>        rm -rf "''${GOPATH}/pkg/mod/cache/download/sumdb"
> -      cp -r "''${GOPATH}/pkg/mod/cache/download" $out
> +      cp -r vendor $out

```suggestion
      cp --reflink=auto vendor $out
```
