From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update biblesync+sword
Date: Wed, 08 Apr 2020 18:49:03 +0000
Message-ID: <84631.rc405740261@nixpkgs.nixlore.dev>
In-Reply-To: <84631.rc404992645@nixpkgs.nixlore.dev>
References: <84631@nixpkgs.nixlore.dev> <84631.rc404992645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84631#discussion_r405740261
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sword/default.nix b/pkgs/development/libraries/sword/default.nix
> @@ -1,13 +1,14 @@
>  { stdenv, fetchurl, pkgconfig, icu, clucene_core, curl }:
>  
> +with stdenv.lib;

for instance neomake uses nix-instantiate and when using `with`, it can't know if a variable is undefined or imported via the `with`, hence it may not trigger errors for undefined variables. I agree `with` is useful but it's best to limit the scope it applies to.
