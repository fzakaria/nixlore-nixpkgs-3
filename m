From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectral: v2019-03-03 -> v2019-08-15
Date: Sat, 27 Jul 2019 15:25:35 +0000
Message-ID: <65354.rc307968492@nixpkgs.nixlore.dev>
In-Reply-To: <65354.rc307968355@nixpkgs.nixlore.dev>
References: <65354@nixpkgs.nixlore.dev> <65354.rc307968355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65354#discussion_r307968492
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/spectral/default.nix b/pkgs/applications/networking/instant-messengers/spectral/default.nix
> @@ -8,35 +8,20 @@
> [...]
> -  inherit (stdenv) lib;
> -
> -  qml2ImportPath = lib.concatMapStringsSep ":" qmlPath [
> -    qtbase.bin qtdeclarative.bin qtquickcontrols2.bin qtgraphicaleffects qtmultimedia
> -  ];
> -
> -in stdenv.mkDerivation rec {
> +stdenv.mkDerivation rec {

Hm, I checked the docs, it seems really confusing to name them the same thing. Plus, I assume `mkDerivation` isn't soley for Qt apps, or is it?

I can take a look at this later and try to get it working with the more succinct syntax. Thanks for pointing this out and linking the docs!
