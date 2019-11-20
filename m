From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Wed, 20 Nov 2019 02:17:51 +0000
Message-ID: <73795.rc348263033@nixpkgs.nixlore.dev>
In-Reply-To: <73795.rc348261646@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev> <73795.rc348261646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#discussion_r348263033
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -18,28 +28,47 @@ let
> [...]
> -  nativeBuildInputs = [ pkgconfig gperf libxslt ];
> -  buildInputs = [ expat ];
> +  nativeBuildInputs = [
> +    gperf
> +    libuuid
> +    libxslt
> +    pkgconfig
> +    autoreconfHook # drop with fcada522913e5e07efa6367eff87ace9f06d24c8 patch.

Yeah, since the patch touches a makefile I believe we have to run it.
