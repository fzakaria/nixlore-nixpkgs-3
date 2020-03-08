From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vale: install documentation and example styles
Date: Sun, 08 Mar 2020 15:10:07 +0000
Message-ID: <81085.rc389378132@nixpkgs.nixlore.dev>
In-Reply-To: <81085.rc384452026@nixpkgs.nixlore.dev>
References: <81085@nixpkgs.nixlore.dev> <81085.rc384452026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81085#discussion_r389378132
X-GitHub-Login: KAction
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

Does it mean that documentation is inaccurate? This [section of Nixpkgs manual](https://nixos.org/nixpkgs/manual/#ssec-go-legacy) says exactly opposite:

    The function buildGoPackage builds legacy Go programs, not supporting Go modules.
