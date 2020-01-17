From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: use autoPatchelfHook, wrap properly
Date: Fri, 17 Jan 2020 18:36:40 +0000
Message-ID: <77850.rc368078265@nixpkgs.nixlore.dev>
In-Reply-To: <77850.rc368016778@nixpkgs.nixlore.dev>
References: <77850@nixpkgs.nixlore.dev> <77850.rc368016778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77850#discussion_r368078265
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -51,61 +69,46 @@ let
> [...]
>  
> +  dontBuild = true;
> +  dontConfigure = true;
> +
>    installPhase = ''
> -    mkdir -p $out
> -    cp -R opt $out
> +    mkdir -p $out/lib

Yes, else `$out/lib` won't have a `Signal` subdir.
