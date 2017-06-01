From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules/generic: add missing PATHs to GOPATH when using nix-shell
Date: Thu, 01 Jun 2017 17:09:58 +0000
Message-ID: <26176.rc119674598@nixpkgs.nixlore.dev>
In-Reply-To: <26176.rc118851242@nixpkgs.nixlore.dev>
References: <26176@nixpkgs.nixlore.dev> <26176.rc118851242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26176#discussion_r119674598
X-GitHub-Login: Mic92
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

@qknight After thinking about it, it is a sane default. If someone would have a `GOPATH` set, it would still do things as before. Otherwise it writes to the nix-shell invocation directory.
