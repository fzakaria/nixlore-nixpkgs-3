From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add spotifyd package and service
Date: Sat, 20 Jul 2019 11:48:01 +0000
Message-ID: <65092.rc305577280@nixpkgs.nixlore.dev>
In-Reply-To: <65092.patch.53841fcea9cb@nixpkgs.nixlore.dev>
References: <65092@nixpkgs.nixlore.dev> <65092.patch.53841fcea9cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65092#discussion_r305577280
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -0,0 +1,47 @@
> [...]
> +  spotifydConf = pkgs.writeText "spotifyd.conf" cfg.config;
> +in
> +{
> +  options = {
> +    services.spotifyd = {
> +      enable = mkEnableOption "spotifyd, a Spotify playing daemon";
> +
> +      config = mkOption {

Would you be up for replacing this with an attribute set? If so I would really love to see a `username` and `passwordFile` option added to this so the user would normally never need to specify any `config` values at all.
