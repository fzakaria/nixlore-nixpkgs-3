From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Sat, 28 Aug 2021 12:27:50 +0000
Message-ID: <66415.rc697863736@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.c5d61a5e93dc@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.c5d61a5e93dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r697863736
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/deliantra/deliantra-server.nix b/pkgs/games/deliantra/deliantra-server.nix
> @@ -0,0 +1,48 @@
> +{ stdenv, lib, fetchurl, perlPackages
> +, autoconf, perl, gperf, optipng, pngnq, rsync, imagemagick, blitz
> +, pkg-config, glib, boost, makeWrapper
> +}:
> +
> +let
> +  perl-deps = with perlPackages; [

This is totally fine but I thought I would let you know about `perl.withPackages` which probably works here as well, just in case you didn't know about it.
