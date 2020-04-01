From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid: fix sanoid.conf generation
Date: Wed, 01 Apr 2020 18:33:24 +0000
Message-ID: <83904.rc401825097@nixpkgs.nixlore.dev>
In-Reply-To: <83904.patch.b62a093a58e1@nixpkgs.nixlore.dev>
References: <83904@nixpkgs.nixlore.dev> <83904.patch.b62a093a58e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83904#discussion_r401825097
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

This is a breaking change that needs to be added to the changelog. My personal opinion is that explicitly defined options should use camel case, but I'm not sure if that is the prevailing sentiment.

Maybe we should just get rid of the explicit options altogether and just make users use `settings`?
