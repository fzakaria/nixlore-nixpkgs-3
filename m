From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: add NixOS tests
Date: Mon, 18 Jun 2018 21:45:41 +0000
Message-ID: <42118.rc196235768@nixpkgs.nixlore.dev>
In-Reply-To: <42118.patch.5509a4d273de@nixpkgs.nixlore.dev>
References: <42118@nixpkgs.nixlore.dev> <42118.patch.5509a4d273de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42118#discussion_r196235768
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mpd.nix b/nixos/tests/mpd.nix
> @@ -0,0 +1,118 @@
> +import ./make-test.nix ({ pkgs, ... }:
> +  let
> +    track = pkgs.fetchurl {
> +      # Sourced from http://freemusicarchive.org/music/Blue_Wave_Theory/Surf_Music_Month_Challenge/Skyhawk_Beach_fade_in
> +      # License: http://creativecommons.org/licenses/by-sa/4.0/
> +
> +      name = "Blue_Wave_Theory-Skyhawk_Beach.mp3";
> +      url = https://freemusicarchive.org/music/download/c7f57c4f783d3226610aaa41c5c2f0c7cbbb2958;

This isn't a persistent url, use `https://freemusicarchive.org/file/music/ccCommunity/Blue_Wave_Theory/Surf_Music_Month_Challenge/Blue_Wave_Theory_-_04_-_Skyhawk_Beach.mp3` instead
