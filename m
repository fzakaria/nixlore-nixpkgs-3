From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exoscale-cli: init at 1.12.0
Date: Tue, 05 May 2020 13:37:14 +0000
Message-ID: <86927.rc420114616@nixpkgs.nixlore.dev>
In-Reply-To: <86927.rc420058016@nixpkgs.nixlore.dev>
References: <86927@nixpkgs.nixlore.dev> <86927.rc420058016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86927#discussion_r420114616
X-GitHub-Login: doronbehar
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

Since you are the upstream maintainer as well, I think you can be trusted to update this to `buildGo115Package` in the future. But, it seems like an unnecessary maintenance burden to me, as the `buildGoPackage` function uses just the mainline Go compiler available, so if you trust Nixpkgs to always default `go` to the latest `go`, you should be fine with `buildGoPackage`.
