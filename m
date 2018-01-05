From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttfautohint: 1.7 -> 1.8.1
Date: Fri, 05 Jan 2018 15:16:09 +0000
Message-ID: <33294.rc159899326@nixpkgs.nixlore.dev>
In-Reply-To: <33294.rc159897517@nixpkgs.nixlore.dev>
References: <33294@nixpkgs.nixlore.dev> <33294.rc159897517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33294#discussion_r159899326
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ttfautohint/default.nix b/pkgs/tools/misc/ttfautohint/default.nix
> @@ -1,23 +1,27 @@
> [...]
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  nativeBuildInputs = [ pkgconfig autoreconfHook ];
>  
>    buildInputs = [ freetype harfbuzz libiconv ] ++ lib.optional enableGUI qtbase;
>  
> -  configureFlags = lib.optional (!enableGUI) "--with-qt=no";
> +  configureFlags = [ ''--with-qt=${if enableGUI then "${qtbase}/lib" else "no"}'' ];

No I don't think so. Any problems with that change?
