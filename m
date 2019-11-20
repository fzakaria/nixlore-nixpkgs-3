From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Wed, 20 Nov 2019 02:34:54 +0000
Message-ID: <73795.rc348266732@nixpkgs.nixlore.dev>
In-Reply-To: <73795.rc348261569@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev> <73795.rc348261569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#discussion_r348266732
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -18,28 +28,47 @@ let
> [...]
>    outputs = [ "bin" "dev" "lib" "out" ]; # $out contains all the config
>  
> -  propagatedBuildInputs = [ freetype ];
> -  nativeBuildInputs = [ pkgconfig gperf libxslt ];
> -  buildInputs = [ expat ];
> +  nativeBuildInputs = [
> +    gperf
> +    libuuid

seems to be fine so I removed it.
