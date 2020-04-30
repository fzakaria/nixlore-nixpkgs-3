From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Thu, 30 Apr 2020 09:03:43 +0000
Message-ID: <86376.rc417863437@nixpkgs.nixlore.dev>
In-Reply-To: <86376.patch.a0ddea1d6a9f@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.patch.a0ddea1d6a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r417863437
X-GitHub-Login: zimbatm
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

External users are going to be confused when their program stop compiling because they still have the goModSha256 in their /nix/store.

Here I would add a check that looks at the go-modules content and complain if it's of the old format with an explanation. The format changed, please update the sha256.
