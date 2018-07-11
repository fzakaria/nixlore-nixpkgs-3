From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: free up floating point textures (patents expired), 8.1.2 -> 8.1.4
Date: Wed, 11 Jul 2018 19:09:46 +0000
Message-ID: <43378.rc201808297@nixpkgs.nixlore.dev>
In-Reply-To: <43378.rc201807746@nixpkgs.nixlore.dev>
References: <43378@nixpkgs.nixlore.dev> <43378.rc201807746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43378#discussion_r201808297
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa-darwin/default.nix b/pkgs/development/libraries/mesa-darwin/default.nix
> @@ -52,6 +52,11 @@ let
>  
>      configurePhase = ":";
>  
> +    configureFlags = [
> +      # NOTE: In Mesa >=18.1.2 - enabled by default: patents on floating point textures expired.
> +      (lib.enableFeature enableTextureFloats "texture-float")
> +    ];
> +

Well, it should be no change from default on this mesa version, so I certainly don't feel strongly about it.
