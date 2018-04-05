From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs module: Clean up platform options
Date: Thu, 05 Apr 2018 20:17:43 +0000
Message-ID: <38485.rc179588252@nixpkgs.nixlore.dev>
In-Reply-To: <38485.patch.c6f7d4367894@nixpkgs.nixlore.dev>
References: <38485@nixpkgs.nixlore.dev> <38485.patch.c6f7d4367894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38485#discussion_r179588252
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -130,26 +131,35 @@ in
> [...]
>      };
>  
> -    crossSystem = mkOption {
> -      type = types.nullOr types.attrs;
> -      default = null;
> +    localSystem = mkOption {
> +      type = types.attrs; # TODO utilize lib.systems.parsedPlatform
> +      example = lib.systems.examples.aarch64-multiplatform;

This would be a fully elaborated platform, and quite large. I could put something minimal too.
