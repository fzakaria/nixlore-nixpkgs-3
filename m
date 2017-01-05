From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Anki: Darwin support
Date: Thu, 05 Jan 2017 19:32:45 +0000
Message-ID: <21681.rc94835096@nixpkgs.nixlore.dev>
In-Reply-To: <21681.rc94829165@nixpkgs.nixlore.dev>
References: <21681@nixpkgs.nixlore.dev> <21681.rc94829165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21681#discussion_r94835096
X-GitHub-Login: matthewbauer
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

Yep. It's needed here because Makefile is not generated until after configurePhase. We should just modify Makefile.in but the line numbers won't be the same.
