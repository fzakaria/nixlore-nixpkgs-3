From: "ryan4729" <ryan4729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.quazip: fix darwin build
Date: Sun, 19 May 2019 01:41:34 +0000
Message-ID: <61355.rc285361143@nixpkgs.nixlore.dev>
In-Reply-To: <61355.rc285340309@nixpkgs.nixlore.dev>
References: <61355@nixpkgs.nixlore.dev> <61355.rc285340309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61355#discussion_r285361143
X-GitHub-Login: ryan4729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quazip/default.nix b/pkgs/development/libraries/quazip/default.nix
> @@ -12,12 +12,15 @@ stdenv.mkDerivation rec {
> [...]
> +  qmakeFlags = [ "quazip" ]
> +    ++ stdenv.lib.optional stdenv.isDarwin [ "LIBS=-lz" ];
>  
> -  meta = {
> +  meta = with stdenv.lib; {
>      description = "Provides access to ZIP archives from Qt programs";
> -    license = stdenv.lib.licenses.gpl2Plus;
> +    license = licenses.gpl2Plus;

Updated license
