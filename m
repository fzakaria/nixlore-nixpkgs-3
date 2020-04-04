From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.idris: Fix build (new GHC 8.8 & old megaparsec 7)
Date: Sat, 04 Apr 2020 02:01:43 +0000
Message-ID: <84131.rc403409031@nixpkgs.nixlore.dev>
In-Reply-To: <84131.patch.645e0348ddb9@nixpkgs.nixlore.dev>
References: <84131@nixpkgs.nixlore.dev> <84131.patch.645e0348ddb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84131#discussion_r403409031
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -162376,6 +162374,27 @@ self: {
> [...]
> +       ];
> +       benchmarkHaskellDepends = [
> +         base containers criterion deepseq text weigh
> +       ];
> +       description = "Monadic parser combinators";
> +       license = stdenv.lib.licenses.bsd2;
> +       hydraPlatforms = stdenv.lib.platforms.none;
> +     }) {};

@peti I know we normally don't commit these changes to `hackage-packages.nix` in PRs, but I was thinking that the daily automatic update should just overwrite this, so there won't be any sort of problems with merge conflicts or anything.

If I was wrong about this (and there does end up being problems), please let me know.
