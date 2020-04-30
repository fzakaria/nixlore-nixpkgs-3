From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Thu, 30 Apr 2020 09:17:49 +0000
Message-ID: <86376.rc417871718@nixpkgs.nixlore.dev>
In-Reply-To: <86376.rc417863437@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.rc417863437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r417871718
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -105,16 +107,18 @@ let
> [...]
>        export GOPATH="$TMPDIR/go"
>        export GOSUMDB=off
> -      export GOPROXY=file://${go-modules}
> -
> +      export GOPROXY=off
>        cd "$modRoot"
> +      rm -rf vendor
> +      cp -r ${go-modules} vendor

This might be a good alternative to renaming the attribute. Renaming could catch the error earlier though.
