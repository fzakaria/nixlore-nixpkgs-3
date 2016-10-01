From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-libpinyin: 1.7.4 -> 1.8.0
Date: Sat, 01 Oct 2016 04:38:48 +0000
Message-ID: <19112.rc81443775@nixpkgs.nixlore.dev>
In-Reply-To: <19112.patch.46bf82312eed@nixpkgs.nixlore.dev>
References: <19112@nixpkgs.nixlore.dev> <19112.patch.46bf82312eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19112#discussion_r81443775
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpinyin/default.nix b/pkgs/development/libraries/libpinyin/default.nix
> @@ -1,19 +1,34 @@
> -{ stdenv, fetchurl, glib, db, pkgconfig }:
> +{ stdenv, fetchurl, fetchFromGitHub, autoreconfHook, glib, db, pkgconfig }:
>  
> -stdenv.mkDerivation {
> -  name = "libpinyin-1.3.0";
> +let
> +  modelData = fetchurl {
> +    url    = "http://downloads.sourceforge.net/libpinyin/models/model12.text.tar.gz";

I suppose not using `mirror://sourceforge` is deliberate?
