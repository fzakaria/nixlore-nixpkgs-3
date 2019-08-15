From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] varnish5: fix build
Date: Thu, 15 Aug 2019 14:15:03 +0000
Message-ID: <66564.rc314327027@nixpkgs.nixlore.dev>
In-Reply-To: <66564.patch.9fe0ee55a798@nixpkgs.nixlore.dev>
References: <66564@nixpkgs.nixlore.dev> <66564.patch.9fe0ee55a798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66564#discussion_r314327027
X-GitHub-Login: jonringer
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

Yea, i was also looking into some of the plugins, they seem to be in an odd state
