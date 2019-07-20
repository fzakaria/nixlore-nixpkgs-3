From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add spotifyd package and service
Date: Sat, 20 Jul 2019 22:23:59 +0000
Message-ID: <65092.rc305595339@nixpkgs.nixlore.dev>
In-Reply-To: <65092.rc305577280@nixpkgs.nixlore.dev>
References: <65092@nixpkgs.nixlore.dev> <65092.rc305577280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65092#discussion_r305595339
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

I didn't realize this could be run without credentials. Sorry. My comment was based on that incorrect assumption.
