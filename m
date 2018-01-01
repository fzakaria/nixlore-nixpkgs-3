From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttfautohint: 1.7 -> 1.8.1
Date: Mon, 01 Jan 2018 21:21:55 +0000
Message-ID: <33294.rc159163938@nixpkgs.nixlore.dev>
In-Reply-To: <33294.patch.f8427deea0da@nixpkgs.nixlore.dev>
References: <33294@nixpkgs.nixlore.dev> <33294.patch.f8427deea0da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33294#discussion_r159163938
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ttfautohint/default.nix b/pkgs/tools/misc/ttfautohint/default.nix
> @@ -17,10 +17,12 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ freetype harfbuzz libiconv ] ++ lib.optional enableGUI qtbase;
>  
> -  configureFlags = lib.optional (!enableGUI) "--with-qt=no";
> +  configureFlags = (if enableGUI then "--with-qt=${qtbase}/lib"  else "--with-qt=no");

Perhaps:

```
configureFlags = [ ''--with-qt=${if enableGUI then "${qtbase}/lib" else "no"}'' ];
```
