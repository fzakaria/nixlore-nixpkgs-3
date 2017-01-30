From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd: Add 'extensions' config option for mediawiki
Date: Mon, 30 Jan 2017 14:12:03 +0000
Message-ID: <22236.rc98447428@nixpkgs.nixlore.dev>
In-Reply-To: <22236.rc98341801@nixpkgs.nixlore.dev>
References: <22236@nixpkgs.nixlore.dev> <22236.rc98341801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22236#discussion_r98447428
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/mediawiki.nix b/nixos/modules/services/web-servers/apache-httpd/mediawiki.nix
> @@ -91,12 +91,16 @@ let
> [...]
>  
>      buildPhase =
>        ''
>          for skin in $skins; do
>            cp -prvd $skin/* skins/
>          done
> +        for extension in $extensions; do
> +          cp -prvd $extension/* extensions/

It might be better, but I'm not familiar with mediawiki and don't know for certain that it'd accept symlinks. It might try to write to them.

As to the /*, note that $extension isn't a single extension; it's a directory containing extensions, which need to be copied including the directory name. That works the same way as for $skin, but if I changed it -- including by using a per-extension derivation -- I'd then need to pass the name of the extension out-of-band somehow.

Which might be fine if we had a complete list of them, but we don't. Today the way to add extensions to MediaWiki in NixOS is for the user to download them and put them in a directory... and that's probably fine.
