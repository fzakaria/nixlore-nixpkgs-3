From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vale: install documentation and example styles
Date: Wed, 26 Feb 2020 12:08:24 +0000
Message-ID: <81085.rc384452026@nixpkgs.nixlore.dev>
In-Reply-To: <81085.patch.90a4f2d9bac4@nixpkgs.nixlore.dev>
References: <81085@nixpkgs.nixlore.dev> <81085.patch.90a4f2d9bac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81085#discussion_r384452026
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

please revert this change, `buildGoPackage` is preferred when upstream vendorizes its dependencies
