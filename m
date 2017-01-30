From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd: Add 'extensions' config option for mediawiki
Date: Mon, 30 Jan 2017 19:41:49 +0000
Message-ID: <22236.rc98523482@nixpkgs.nixlore.dev>
In-Reply-To: <22236.rc98341801@nixpkgs.nixlore.dev>
References: <22236@nixpkgs.nixlore.dev> <22236.rc98341801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22236#discussion_r98523482
X-GitHub-Login: kevincox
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

> I'm not familiar with mediawiki

Well I presume you are testing this somehow? So if you can try and see if it works. I don't see why it wouldn't unless mediawiki was doing something quite odd.

> It might try to write to them.

This won't be allowed in either case as the nix store is mounted read only.

> As to the /*, note that $extension isn't a single extension; it's a directory containing extensions. ...

Ah, I see. That's fine then.
