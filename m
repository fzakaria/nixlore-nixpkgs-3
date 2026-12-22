From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Tue, 22 Dec 2026 13:28:24 +0000
Message-ID: <547171.rc5017843628@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r5017843628
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-secrets/failure-recovery/config/cow-good.nix b/nixos/tests/nixos-secrets/failure-recovery/config/cow-good.nix
> @@ -0,0 +1,18 @@
> +{ lib, ... }:
> +{
> +  secrets.store.derived = {
> +    dependencies = [ "greeting" ];
> +    files.cow-greeting = { };
> +    generate =
> +      { pkgs, ... }:
> +      pkgs.writeShellScript "gen-derived" ''

writeShellApplication would be nicer since it offers `runtimeInputs` so you dont have to construct `makeBinPath` manually every time.

But writeShellApplication would fail the shellCheck because $in and $out are not known. 
So you always have to suppress the lint.

Neither way makes me fully happy yet.
