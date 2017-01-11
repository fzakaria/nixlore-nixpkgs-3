From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Anki: Darwin support
Date: Wed, 11 Jan 2017 20:30:20 +0000
Message-ID: <21681.rc95665156@nixpkgs.nixlore.dev>
In-Reply-To: <21681.rc95595634@nixpkgs.nixlore.dev>
References: <21681@nixpkgs.nixlore.dev> <21681.rc95595634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21681#discussion_r95665156
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
> @@ -12,30 +13,26 @@ stdenv.mkDerivation rec {
>      ++ stdenv.lib.optional (!stdenv.isDarwin) alsaLib;
>  
>    configureFlags = stdenv.lib.optionals stdenv.isDarwin
> -    [ "--build=x86_64" "--without-oss" "--enable-static" "--enable-shared" ];
> +    [ "--disable-mac-universal" ];

That's what I mean. Does it need to be conditional at all? Wouldn't a linux build just ignore the flag?
