From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: build each package single-threaded
Date: Wed, 06 Feb 2019 10:17:27 +0000
Message-ID: <53390.rc254209978@nixpkgs.nixlore.dev>
In-Reply-To: <53390.patch.18a64efbd08d@nixpkgs.nixlore.dev>
References: <53390@nixpkgs.nixlore.dev> <53390.patch.18a64efbd08d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53390#discussion_r254209978
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -163,11 +163,12 @@ let
> [...]
>          touch $TMPDIR/buildFlagsArray
>        fi
> -      export -f buildGoDir # xargs needs to see the function
>        if [ -z "$enableParallelBuilding" ]; then
>            export NIX_BUILD_CORES=1
>        fi
> -      getGoDirs "" | xargs -n1 -P $NIX_BUILD_CORES bash -c 'buildGoDir install "$@"' --
> +      for pkg in getGoDirs ""; do

my bad:
```suggestion
      for pkg in $(getGoDirs ""); do
```
