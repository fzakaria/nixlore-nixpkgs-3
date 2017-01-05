From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Anki: Darwin support
Date: Thu, 05 Jan 2017 19:42:33 +0000
Message-ID: <21681.rc94837062@nixpkgs.nixlore.dev>
In-Reply-To: <21681.rc94829165@nixpkgs.nixlore.dev>
References: <21681@nixpkgs.nixlore.dev> <21681.rc94829165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21681#discussion_r94837062
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
> @@ -12,7 +13,9 @@ stdenv.mkDerivation rec {
> [...]
>    configureFlags = stdenv.lib.optionals stdenv.isDarwin
> -    [ "--build=x86_64" "--without-oss" "--enable-static" "--enable-shared" ];
> +    [ "--disable-mac-universal" ];
> +
> +  propagatedBuildInputs = stdenv.lib.optionals stdenv.isDarwin [ AudioUnit AudioToolbox CoreAudio CoreServices Carbon ];
>  
>    preBuild = stdenv.lib.optionalString stdenv.isDarwin ''
>      sed -i '50 i\

I would prefer a patch that fixes the `Makefile.in` then, if that's possible.
