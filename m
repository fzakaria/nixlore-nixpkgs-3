From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vale: install documentation and example styles
Date: Sun, 02 Aug 2020 17:18:40 +0000
Message-ID: <81085.rc464101608@nixpkgs.nixlore.dev>
In-Reply-To: <81085.rc384452026@nixpkgs.nixlore.dev>
References: <81085@nixpkgs.nixlore.dev> <81085.rc384452026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81085#discussion_r464101608
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/vale/default.nix b/pkgs/tools/text/vale/default.nix
> @@ -1,10 +1,11 @@
> -{ stdenv, buildGoPackage, fetchFromGitHub }:
> +{ stdenv, buildGoModule, fetchFromGitHub }:
>  
> -buildGoPackage rec {
> +buildGoModule rec {

This is debated, `buildGoPackage` is recommended when upstream vendorizes its dependencies (`vendor/` directory). See: https://github.com/NixOS/nixpkgs/issues/84826
