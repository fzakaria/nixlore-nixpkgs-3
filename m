From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt59.qtbase: fix darwin build so qtdeclarative can build
Date: Tue, 26 Sep 2017 22:48:24 +0000
Message-ID: <29812.rc141205442@nixpkgs.nixlore.dev>
In-Reply-To: <29812.rc141173036@nixpkgs.nixlore.dev>
References: <29812@nixpkgs.nixlore.dev> <29812.rc141173036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29812#discussion_r141205442
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.9/qtbase/default.nix b/pkgs/development/libraries/qt-5/5.9/qtbase/default.nix
> @@ -80,7 +80,7 @@ stdenv.mkDerivation {
>  
>    patches =
>      copyPathsToStore (lib.readPathsFromFile ./. ./series)
> -    ++ stdenv.lib.optional stdenv.isDarwin ./darwin-cf.patch;
> +    ++ stdenv.lib.optional stdenv.isDarwin (lib.readPathsFromFile ./. ./darwin-series);

> I don't really get why it's done like that for the other patches either, what's the advantage over just a list of paths?

I can point `quilt` at that list of patches and work with them on top of the unpacked sources (almost) as if it was Git.
