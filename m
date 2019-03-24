From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcaca: make x11 optional, disabled on darwin
Date: Sun, 24 Mar 2019 20:49:48 +0000
Message-ID: <57687.rc268452217@nixpkgs.nixlore.dev>
In-Reply-To: <57687.patch.3152d499a9ad@nixpkgs.nixlore.dev>
References: <57687@nixpkgs.nixlore.dev> <57687.patch.3152d499a9ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57687#discussion_r268452217
X-GitHub-Login: aanderse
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

I didn't check the libcaca docs but wanted to make double check just to be sure... explicitly defining `X_DISPLAY_MISSING` is still required even after passing `--enable-x11` to the configure flags?
