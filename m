From: "dramaturg" <dramaturg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exoscale-cli: init at 1.12.0
Date: Tue, 05 May 2020 21:42:01 +0000
Message-ID: <86927.rc420424094@nixpkgs.nixlore.dev>
In-Reply-To: <86927.rc420058016@nixpkgs.nixlore.dev>
References: <86927@nixpkgs.nixlore.dev> <86927.rc420058016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86927#discussion_r420424094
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

I want to make sure it's as close as possible to the binaries we publish.
This release was developed and tested with go 1.14 so I'd like to make sure the binary produced by nix does the same. In fact I just realized our readme is not up to date regarding this. :-)
