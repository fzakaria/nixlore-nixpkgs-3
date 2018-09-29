From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renoise: add mpg123 to runtime deps
Date: Sat, 29 Sep 2018 18:24:42 +0000
Message-ID: <47435.rc221436120@nixpkgs.nixlore.dev>
In-Reply-To: <47435.patch.254fd85d7d03@nixpkgs.nixlore.dev>
References: <47435@nixpkgs.nixlore.dev> <47435.patch.254fd85d7d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47435#discussion_r221436120
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
> @@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
>          releasePath
>      else throw "Platform is not supported by Renoise";
>  
> -  buildInputs = [ libX11 libXext libXcursor libXrandr alsaLib libjack2 ];
> +  buildInputs = [ libX11 libXext libXcursor libXrandr alsaLib libjack2 mpg123 ];

There is `makeWrapper` that can be used to put mpg123 into the PATH of renoise.
