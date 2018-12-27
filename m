From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Thu, 27 Dec 2018 18:20:42 +0000
Message-ID: <52638.rc244202340@nixpkgs.nixlore.dev>
In-Reply-To: <52638.patch.c29854b49dbd@nixpkgs.nixlore.dev>
References: <52638@nixpkgs.nixlore.dev> <52638.patch.c29854b49dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52638#discussion_r244202340
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -0,0 +1,113 @@
> [...]
> +  options = {
> +    services.miniflux = {
> +      enable = mkEnableOption "miniflux";
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.miniflux;
> +        defaultText = "pkgs.miniflux";
> +        description = "Which miniflux package to use.";

If there are no alternative packages or any other good reason to have such an option, I prefer not to have it, see https://github.com/NixOS/nixpkgs/issues/50476
