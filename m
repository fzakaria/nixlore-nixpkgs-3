From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hookup: fix build
Date: Sat, 29 Feb 2020 05:16:36 +0000
Message-ID: <81322.rc386002646@nixpkgs.nixlore.dev>
In-Reply-To: <81322@nixpkgs.nixlore.dev>
References: <81322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81322#discussion_r386002646
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -98919,7 +98919,6 @@ self: {
>         description = "Console IRC client";
>         license = stdenv.lib.licenses.isc;
>         hydraPlatforms = stdenv.lib.platforms.none;
> -       broken = true;

In general, this file shouldn't be edited by hand.  It is regenerated once a day or so, based on `configuration-hackage2nix.yaml `.

Can you remove the two edits here?
