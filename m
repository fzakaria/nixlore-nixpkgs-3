From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elk6Version 6.3.2 -> 6.4.1
Date: Mon, 24 Sep 2018 12:34:13 +0000
Message-ID: <47118.rc219818496@nixpkgs.nixlore.dev>
In-Reply-To: <47118.rc219541355@nixpkgs.nixlore.dev>
References: <47118@nixpkgs.nixlore.dev> <47118.rc219541355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47118#discussion_r219818496
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/elasticsearch/plugins.nix b/pkgs/servers/search/elasticsearch/plugins.nix
> @@ -6,6 +6,8 @@ let
>      installPhase ? ''
>        mkdir -p $out/config
>        mkdir -p $out/plugins
> +      mkdir -p $out/lib
> +      cp -r ${elasticsearch-oss}/lib/* $out/lib/

ah I see, we can, what are the advantages/disadvantages?
