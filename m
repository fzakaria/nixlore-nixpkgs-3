From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd: Add 'extensions' config option for mediawiki
Date: Sat, 28 Jan 2017 23:45:19 +0000
Message-ID: <22236.rc98341801@nixpkgs.nixlore.dev>
In-Reply-To: <22236.patch.9b2d4a9fce1e@nixpkgs.nixlore.dev>
References: <22236@nixpkgs.nixlore.dev> <22236.patch.9b2d4a9fce1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22236#discussion_r98341801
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

Would it be better to have each extension in it's own store path and using symlinks here?

Also you don't need the `/*` if you are using `-r`.
