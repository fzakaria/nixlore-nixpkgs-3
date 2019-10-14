From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arion: init at 0.1.0.0
Date: Mon, 14 Oct 2019 14:11:17 +0000
Message-ID: <71092.rc334501795@nixpkgs.nixlore.dev>
In-Reply-To: <71092.rc334468251@nixpkgs.nixlore.dev>
References: <71092@nixpkgs.nixlore.dev> <71092.rc334468251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71092#discussion_r334501795
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -30842,7 +30842,6 @@ self: {
>         description = "Run docker-compose with help from Nix/NixOS";
>         license = stdenv.lib.licenses.asl20;
>         hydraPlatforms = stdenv.lib.platforms.none;
> -       broken = true;

> How can you tell I didn't run it?

As far as I know, in general `hackage2nix` is run automatically by some sort of CI setup by peti.  So when people send PRs to nixpkgs, they are often asked to not change `pkgs/development/haskell-modules/hackage-packages.nix` by hand, because it will sometimes cause merge conflicts.

Also, `hackage2nix` will always(?) remove both the `broken = true;` _and_ `hydraPlatforms = stdenv.lib.platforms.none;` lines.
