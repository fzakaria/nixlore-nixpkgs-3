From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: platforms.gnu -> gnu ++ linux, allow using musl
Date: Tue, 01 May 2018 00:11:13 +0000
Message-ID: <39773.rc185143821@nixpkgs.nixlore.dev>
In-Reply-To: <39773.patch.4b7b083bcbff@nixpkgs.nixlore.dev>
References: <39773@nixpkgs.nixlore.dev> <39773.patch.4b7b083bcbff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39773#discussion_r185143821
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/inetutils/default.nix b/pkgs/tools/networking/inetutils/default.nix
> @@ -48,6 +48,6 @@ stdenv.mkDerivation rec {
>      license = stdenv.lib.licenses.gpl3Plus;
>  
>      maintainers = [ ];
> -    platforms = stdenv.lib.platforms.gnu;
> +    platforms = stdenv.lib.platforms.gnu ++ stdenv.lib.platforms.linux;

This one should be stdenv.lib.platforms.unix (it works on Darwin)
