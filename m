From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next
Date: Mon, 13 Aug 2018 13:11:26 +0000
Message-ID: <44867.rc209602333@nixpkgs.nixlore.dev>
In-Reply-To: <44867.rc209575120@nixpkgs.nixlore.dev>
References: <44867@nixpkgs.nixlore.dev> <44867.rc209575120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44867#discussion_r209602333
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
> @@ -139,37 +139,40 @@ stdenv.mkDerivation rec {
>  
>    prefixKey = "-prefix ";
>  
> -  ${if stdenv.hostPlatform == stdenv.buildPlatform then null else "configurePlatforms"} = [];
> +  configurePlatforms = [];
>    configureFlags = let
> +    mk = cond: name: "-${lib.optionalString cond "no-"}${name}";

Same thing for qt3.
