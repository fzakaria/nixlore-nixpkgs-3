From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: adding jormungandr service
Date: Thu, 22 Aug 2019 01:32:02 +0000
Message-ID: <67213.rc316465264@nixpkgs.nixlore.dev>
In-Reply-To: <67213.patch.ddc0521ebf64@nixpkgs.nixlore.dev>
References: <67213@nixpkgs.nixlore.dev> <67213.patch.ddc0521ebf64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67213#discussion_r316465264
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jormungandr.nix b/nixos/modules/services/networking/jormungandr.nix
> @@ -0,0 +1,96 @@
> [...]
> +  inherit (lib) mkEnableOption mkIf mkOption;
> +  inherit (lib) optionalString types;
> +
> +  dataDir = "/var/lib/jormungandr";
> +
> +  # Default settings so far, as the service matures we will
> +  # move these out as separate settings
> +  configSettings = {

Are you familiar with [rfc42](https://github.com/NixOS/rfcs/pull/42) yet? Specifically the `settings` option may be of interest to you.
