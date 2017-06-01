From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules/generic: add missing PATHs to GOPATH when using nix-shell
Date: Thu, 01 Jun 2017 12:24:40 +0000
Message-ID: <26176.rc119599273@nixpkgs.nixlore.dev>
In-Reply-To: <26176.rc118851242@nixpkgs.nixlore.dev>
References: <26176@nixpkgs.nixlore.dev> <26176.rc118851242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26176#discussion_r119599273
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -198,7 +198,7 @@ go.stdenv.mkDerivation (
>       ln -s "${dep.src}" "$d/src/${dep.goPackagePath}"
>    ''
>    ) goPath) + ''
> -    export GOPATH="$d:$GOPATH"
> +    export GOPATH=${lib.concatStringsSep ":" ( ["$d"] ++ ["$GOPATH"] ++ ["$PWD"] ++ extraSrcPaths)}

Isn't that a `vendor/` use case? Like for example https://github.com/hashicorp/consul/tree/master/vendor ?
