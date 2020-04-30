From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Thu, 30 Apr 2020 09:17:02 +0000
Message-ID: <86376.rc417871302@nixpkgs.nixlore.dev>
In-Reply-To: <86376.rc417859385@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.rc417859385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r417871302
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -64,15 +64,17 @@ let
> [...]
>        runHook postConfigure
>      '';
>  
>      buildPhase = args.modBuildPhase or ''
>        runHook preBuild
>  
> -      go mod download
> +      if [ ! -f vendor ];

Maybe the fetcher should fail in that case?
