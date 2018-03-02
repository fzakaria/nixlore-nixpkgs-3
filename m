From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman : 5.5.2 -> 5.5.3
Date: Fri, 02 Mar 2018 14:43:16 +0000
Message-ID: <35201.rc171864399@nixpkgs.nixlore.dev>
In-Reply-To: <35201.rc169230611@nixpkgs.nixlore.dev>
References: <35201@nixpkgs.nixlore.dev> <35201.rc169230611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35201#discussion_r171864399
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -16,10 +16,15 @@ stdenv.mkDerivation rec {
>  
>    buildPhase = ":";   # nothing to build
>  
> +  icon = fetchurl {
> +    url = "https://www.getpostman.com/img-rebrand/logo.png";

You can also specify the icon name:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/rocksndiamonds/default.nix#L16
and install it into the right location: https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/rocksndiamonds/default.nix#L36
