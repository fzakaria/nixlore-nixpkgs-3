From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mari0: init at 1.6.2
Date: Thu, 07 May 2020 19:16:08 +0000
Message-ID: <87034.rc421734899@nixpkgs.nixlore.dev>
In-Reply-To: <87034.rc421727204@nixpkgs.nixlore.dev>
References: <87034@nixpkgs.nixlore.dev> <87034.rc421727204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87034#discussion_r421734899
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mari0/default.nix b/pkgs/games/mari0/default.nix
> @@ -0,0 +1,50 @@
> +{ stdenv, fetchFromGitHub, zip, love_11, lua, makeWrapper, makeDesktopItem }:
> +
> +let
> +  pname = "mari0";
> +  version = "1.6.2";

So you would also move the `makeDesktopItem` inline then, since it relies on pname?

I've adapted this from https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/rimshot/default.nix
