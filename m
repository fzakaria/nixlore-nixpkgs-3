From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: 1.12 -> 1.13.1
Date: Sat, 14 Sep 2019 09:45:12 +0000
Message-ID: <68732.rc324419162@nixpkgs.nixlore.dev>
In-Reply-To: <68732.patch.a8303d24942c@nixpkgs.nixlore.dev>
References: <68732@nixpkgs.nixlore.dev> <68732.patch.a8303d24942c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68732#discussion_r324419162
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/shared-mime-info/default.nix b/pkgs/data/misc/shared-mime-info/default.nix
> @@ -1,17 +1,17 @@
> -{stdenv, fetchurl, pkgconfig, gettext, perlPackages, intltool
> +{stdenv, fetchurl, pkgconfig, gettext, perlPackages, itstool
>  , libxml2, glib}:
>  
> -let version = "1.12"; in
> -stdenv.mkDerivation {
> +let version = "1.13.1"; in
> +stdenv.mkDerivation rec {

if you start using rec, let's move the version in the attrset.
