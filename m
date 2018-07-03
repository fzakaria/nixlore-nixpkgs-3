From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: create compatibility symlink to fix desktop icon (18.03)
Date: Tue, 03 Jul 2018 22:53:01 +0000
Message-ID: <42847.rc199970712@nixpkgs.nixlore.dev>
In-Reply-To: <42847.rc199969081@nixpkgs.nixlore.dev>
References: <42847@nixpkgs.nixlore.dev> <42847.rc199969081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42847#discussion_r199970712
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
> @@ -18,7 +18,16 @@ in stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    postInstall = ''
> +    mkdir -p $out/share/{applications,pixmaps}
> +    cp ../application/resources/multimc/scalable/multimc.svg $out/share/pixmaps

Stuff for like apps like this with pixmaps... with java? Idk :joy:
