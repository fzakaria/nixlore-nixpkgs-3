From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcaca: make x11 optional, disabled on darwin
Date: Sun, 24 Mar 2019 22:14:59 +0000
Message-ID: <57687.rc268455921@nixpkgs.nixlore.dev>
In-Reply-To: <57687.rc268452217@nixpkgs.nixlore.dev>
References: <57687@nixpkgs.nixlore.dev> <57687.rc268452217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57687#discussion_r268455921
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcaca/default.nix b/pkgs/development/libraries/libcaca/default.nix
> @@ -13,8 +15,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  propagatedBuildInputs = [ ncurses zlib imlib2 pkgconfig libX11 ]
> -   ++ stdenv.lib.optional stdenv.isDarwin libXext;
> +  configureFlags = [
> +    (if x11Support then "--enable-x11" else "--disable-x11")
> +    ];
> +
> +  NIX_CFLAGS_COMPILE = stdenv.lib.optional (!x11Support) "-DX_DISPLAY_MISSING";

IIRC the code that checks the define is in `imlib2`. Is there something like a `propagatedCPPFlags`? I guess it would be cleaner if `imlib2-nox` propagated that define.
