From: "dramaturg" <dramaturg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exoscale-cli: init at 1.12.0
Date: Tue, 05 May 2020 12:50:33 +0000
Message-ID: <86927.rc420083058@nixpkgs.nixlore.dev>
In-Reply-To: <86927.rc420058016@nixpkgs.nixlore.dev>
References: <86927@nixpkgs.nixlore.dev> <86927.rc420058016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86927#discussion_r420083058
X-GitHub-Login: dramaturg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/exoscale-cli/default.nix b/pkgs/tools/admin/exoscale-cli/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchurl, buildGo114Package, substituteAll, fetchgit }:
> +
> +let
> +  version = "1.12.0";
> +  rev = "4b82b898b56ea238eb80ac38da40dc8a460a7de7";
> +in
> +buildGo114Package {

The tool is developed and built with go 1.14 so I wanted to ensure this derivation is in line with that.
