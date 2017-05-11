From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgtpuzzles: fix broken gtk3 file dialog
Date: Thu, 11 May 2017 06:51:53 +0000
Message-ID: <25694.rc115915434@nixpkgs.nixlore.dev>
In-Reply-To: <25694.patch.5d3026e05d23@nixpkgs.nixlore.dev>
References: <25694@nixpkgs.nixlore.dev> <25694.patch.5d3026e05d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25694#discussion_r115915434
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sgt-puzzles/default.nix b/pkgs/games/sgt-puzzles/default.nix
> @@ -1,28 +1,25 @@
> -{stdenv, gtk3, makeWrapper, pkgconfig, libX11, perl, fetchurl, automake115x, autoconf}:
> -let
> +{ stdenv, fetchurl
> +, gtk3, libX11
> +, makeWrapper, pkgconfig, perl, autoreconfHook, wrapGAppsHook

`wrapGAppsHook` is usually the better, more complete fix here.
