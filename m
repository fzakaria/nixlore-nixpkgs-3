From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] varnish5: fix build
Date: Wed, 14 Aug 2019 06:50:20 +0000
Message-ID: <66564.rc313726176@nixpkgs.nixlore.dev>
In-Reply-To: <66564.patch.9fe0ee55a798@nixpkgs.nixlore.dev>
References: <66564@nixpkgs.nixlore.dev> <66564.patch.9fe0ee55a798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66564#discussion_r313726176
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
> @@ -13,8 +13,8 @@ let
>  
>        nativeBuildInputs = [ pkgconfig ];
>        buildInputs = [
> -        pcre libxslt groff ncurses readline python3 libedit
> -        python3.pkgs.docutils makeWrapper
> +        pcre libxslt groff ncurses readline python libedit
> +        python.pkgs.docutils makeWrapper
>        ] ++ extraBuildInputs;

@jonringer do you mind addressing this? I will merge it afterwards.
