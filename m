From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid: fix sanoid.conf generation
Date: Wed, 01 Apr 2020 21:03:51 +0000
Message-ID: <83904.rc401908009@nixpkgs.nixlore.dev>
In-Reply-To: <83904.rc401825097@nixpkgs.nixlore.dev>
References: <83904@nixpkgs.nixlore.dev> <83904.rc401825097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83904#discussion_r401908009
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -56,22 +56,12 @@ let
> [...]
> -      autosnap = mkDefault config.autosnap;
> +      default = {};
>      };
>    };
>  
>    datasetOptions = {
> -    useTemplate = mkOption {
> +    use_template = mkOption {

The `settings` option has specific conventions associated with it, see: https://github.com/NixOS/rfcs/pull/42. In particular, all the explicit options should also be implemented through the `settings` option.
