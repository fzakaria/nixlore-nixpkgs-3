From: "j-hao" <j-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt59.qtbase: fix darwin build so qtdeclarative can build
Date: Wed, 27 Sep 2017 00:27:39 +0000
Message-ID: <29812.rc141219434@nixpkgs.nixlore.dev>
In-Reply-To: <29812.rc141173036@nixpkgs.nixlore.dev>
References: <29812@nixpkgs.nixlore.dev> <29812.rc141173036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29812#discussion_r141219434
X-GitHub-Login: j-hao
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

Oh, I just follow the current way of qt* modules. They are using a list of patches even for just one patch. Like https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/libraries/qt-5/5.9/qtdeclarative

@LnL7 are you sure you pulled in all the changes? Looks like the patch file is not in your test env
