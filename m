From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] haskellPackages.ghcide: Fix build
Date: Mon, 04 May 2020 01:27:52 +0000
Message-ID: <86659.rc419185895@nixpkgs.nixlore.dev>
In-Reply-To: <86659.patch.4363f710e383@nixpkgs.nixlore.dev>
References: <86659@nixpkgs.nixlore.dev> <86659.patch.4363f710e383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86659#discussion_r419185895
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -96014,7 +96014,6 @@ self: {
>         description = "The core of an IDE";
>         license = stdenv.lib.licenses.asl20;
>         hydraPlatforms = stdenv.lib.platforms.none;
> -       broken = true;

You'll have to remove the `hydraPlatforms = stdenv.lib.platforms.none;` lines here as well.

If you don't remove them, then Hydra won't build these packages on any platforms, and you won't get builds from the cache.
