From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Tue, 05 May 2020 16:25:33 +0000
Message-ID: <86376.rc420240286@nixpkgs.nixlore.dev>
In-Reply-To: <86376.patch.a0ddea1d6a9f@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.patch.a0ddea1d6a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r420240286
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -64,15 +66,19 @@ let
> [...]
>      '';
>  
>      buildPhase = args.modBuildPhase or ''
>        runHook preBuild
>  
> -      go mod download
> +      if [ -e vendor ]; then
> +        echo "vendor folder exists, please set vendorSha256=null"

```suggestion
        echo "vendor folder exists, please set 'vendorSha256 = null;' in your expression"
```
