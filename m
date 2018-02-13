From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 13 Feb 2018 18:46:22 +0000
Message-ID: <34645.rc167962626@nixpkgs.nixlore.dev>
In-Reply-To: <34645.patch.2d772d52ae92@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.patch.2d772d52ae92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r167962626
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbfd/default.nix b/pkgs/development/libraries/libbfd/default.nix
> @@ -11,17 +11,20 @@ stdenv.mkDerivation rec {
> [...]
> +  postAutoreconf = ''
>      cd bfd
>    '';
>  
>    nativeBuildInputs = [ autoreconfHook264 bison ];
>    buildInputs = [ libiberty zlib ];
>  
> -  configurePlatforms = [ "build" "host" ];

Err its still good to have these in all cases, I think. I'd do that for all autoconf-based packages if I could easily tell them apart.
