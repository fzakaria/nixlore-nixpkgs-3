From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttfautohint: 1.7 -> 1.8.1
Date: Fri, 05 Jan 2018 15:56:31 +0000
Message-ID: <33294.rc159909565@nixpkgs.nixlore.dev>
In-Reply-To: <33294.rc159897517@nixpkgs.nixlore.dev>
References: <33294@nixpkgs.nixlore.dev> <33294.rc159897517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33294#discussion_r159909565
X-GitHub-Login: orivej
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

No, but it looks suspicious.

I have little time to review at the moment, but I noticed this PR due to the darwin build failure, whereas I knew that ttfautohint GUI used to work on darwin. I understand that master is in the bad shape now, but in general I expect that PRs that fail to build on the declared platforms are not merged. I had to fix `mysql.connector-c` in b41e5ece146a6357364ca2dd1a95ece6c22d257a and `ttfautohint` in d1204e65c4f4d0edfe6d395805e33abee3837439.
