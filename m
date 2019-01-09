From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: build each package single-threaded
Date: Wed, 09 Jan 2019 08:22:09 +0000
Message-ID: <53390.rc246291415@nixpkgs.nixlore.dev>
In-Reply-To: <53390.patch.18a64efbd08d@nixpkgs.nixlore.dev>
References: <53390@nixpkgs.nixlore.dev> <53390.patch.18a64efbd08d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53390#discussion_r246291415
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -167,7 +167,7 @@ let
>        if [ -z "$enableParallelBuilding" ]; then
>            export NIX_BUILD_CORES=1
>        fi
> -      getGoDirs "" | xargs -n1 -P $NIX_BUILD_CORES bash -c 'buildGoDir install "$@"' --

I think we still need -n1. However it would might be easier to just loop over `getGoDirs` in a bash for-loop since we no longer need parallel execution.
