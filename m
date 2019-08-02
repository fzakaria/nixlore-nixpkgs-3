From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: add support for Pluto, soundcards, and optionally USRP
Date: Fri, 02 Aug 2019 11:56:38 +0000
Message-ID: <65671.rc310098752@nixpkgs.nixlore.dev>
In-Reply-To: <65671.patch.1f0253997cd5@nixpkgs.nixlore.dev>
References: <65671@nixpkgs.nixlore.dev> <65671.patch.1f0253997cd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65671#discussion_r310098752
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiio/default.nix b/pkgs/development/libraries/libiio/default.nix
> @@ -17,7 +18,17 @@ stdenv.mkDerivation rec {
> [...]
>  
>    nativeBuildInputs = [ cmake flex bison ];
> -  buildInputs = [ libxml2 ];
> +  buildInputs = [ libxml2 libusb1 ];
> +
> +  postPatch = ''
> +    substituteInPlace libiio.rules.cmakein \
> +      --replace /bin/sh ${runtimeShell}

Why is that necessary? `/bin/sh` should work just fine?
