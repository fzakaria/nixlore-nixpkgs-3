From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcaca: make x11 optional, disabled on darwin
Date: Sun, 24 Mar 2019 02:17:23 +0000
Message-ID: <57687.rc268415987@nixpkgs.nixlore.dev>
In-Reply-To: <57687.patch.3152d499a9ad@nixpkgs.nixlore.dev>
References: <57687@nixpkgs.nixlore.dev> <57687.patch.3152d499a9ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57687#discussion_r268415987
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcaca/default.nix b/pkgs/development/libraries/libcaca/default.nix
> @@ -13,8 +15,16 @@ stdenv.mkDerivation rec {
> [...]
> +    (if x11Support then "--enable-x11" else "--disable-x11")
> +    ];
> +
> +  NIX_CFLAGS_COMPILE = stdenv.lib.optional (!x11Support) "-DX_DISPLAY_MISSING";
> +
> +  enableParallelBuilding = true;
> +
> +  propagatedBuildInputs = [ ncurses zlib imlib2-nox pkgconfig ]

I see that imlib2-nox explicitly disables X11 support. Wouldn't this be better as:
`propagatedBuildInputs = [ ncurses zlib pkgconfig ] ++ stdenv.lib.optionals x11Support [ imlib2 libX11 libxext ] ++ stdenv.lib.optional imlib2-nox` or better yet `propagatedBuildInputs = [ ncurses zlib pkgconfig (imlib2.override { inherit x11Support; }) ] ++ stdenv.lib.optionals x11Support [ libX11 libxext ];`?
