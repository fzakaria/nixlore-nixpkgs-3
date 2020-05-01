From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Fri, 01 May 2020 01:20:16 +0000
Message-ID: <86376.rc418374645@nixpkgs.nixlore.dev>
In-Reply-To: <86376.rc417863437@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.rc417863437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r418374645
X-GitHub-Login: c00w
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

Just did the rename instead - makes life easier.
