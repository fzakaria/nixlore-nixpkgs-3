From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha28
Date: Tue, 20 Aug 2019 20:58:53 +0000
Message-ID: <67076.rc315900352@nixpkgs.nixlore.dev>
In-Reply-To: <67076.patch.7823a68d2a96@nixpkgs.nixlore.dev>
References: <67076@nixpkgs.nixlore.dev> <67076.patch.7823a68d2a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67076#discussion_r315900352
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
> @@ -0,0 +1,81 @@
> +{ stdenv, fetchFromGitHub, makeWrapper, requireFile
> +, openal, curl, libogg, libvorbis
> +, SDL2, SDL2_image, zlib
> +, unfree_assets ? false }:
> +
> +with stdenv.lib;

I personally disagree with the use of a file wide lib import here though if you are doing this then I believe the `with stdenv.lib` below when defining `meta` is redundant
