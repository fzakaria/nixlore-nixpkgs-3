From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt59.qtbase: fix darwin build so qtdeclarative can build
Date: Wed, 27 Sep 2017 20:33:57 +0000
Message-ID: <29812.rc141460092@nixpkgs.nixlore.dev>
In-Reply-To: <29812.rc141173036@nixpkgs.nixlore.dev>
References: <29812@nixpkgs.nixlore.dev> <29812.rc141173036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29812#discussion_r141460092
X-GitHub-Login: LnL7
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

Ah yes, that must be it. The hydra builds would have the same problem.
