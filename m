From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zoneminder: Fix package and service build
Date: Thu, 27 Jun 2019 07:33:08 +0000
Message-ID: <63824.rc298042274@nixpkgs.nixlore.dev>
In-Reply-To: <63824.rc297953285@nixpkgs.nixlore.dev>
References: <63824@nixpkgs.nixlore.dev> <63824.rc297953285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63824#discussion_r298042274
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zoneminder/default.nix b/pkgs/servers/zoneminder/default.nix
> @@ -182,6 +182,9 @@ in stdenv.mkDerivation rec {
>      ln -s $out/share/zoneminder/www $out/share/zoneminder/www/zm
>    '';
>  
> +  # libdl.so.2: error adding symbols: DSO missing from command line
> +  LDFLAGS = "-ldl";

I'm curious what changed and broke the build though.
