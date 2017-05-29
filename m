From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules/generic: add missing PATHs to GOPATH when using nix-shell
Date: Mon, 29 May 2017 14:08:24 +0000
Message-ID: <26176.rc118943380@nixpkgs.nixlore.dev>
In-Reply-To: <26176.rc118851242@nixpkgs.nixlore.dev>
References: <26176@nixpkgs.nixlore.dev> <26176.rc118851242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26176#discussion_r118943380
X-GitHub-Login: qknight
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

@zimbatm as i said, this is only relevant for `nix-shell` as it is used with `shellHook` only. not related to `nix-build`.
