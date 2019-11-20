From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Wed, 20 Nov 2019 02:24:02 +0000
Message-ID: <73795.rc348264498@nixpkgs.nixlore.dev>
In-Reply-To: <73795.rc348261569@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev> <73795.rc348261569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#discussion_r348264498
X-GitHub-Login: jtojnar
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

I would expect it go to `buildInputs`. But the package has a ton of stuff in it so maybe it is indeed used during build (it is actually alias of util-linux here).
