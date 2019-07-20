From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add spotifyd package and service
Date: Sat, 20 Jul 2019 19:09:16 +0000
Message-ID: <65092.rc305589952@nixpkgs.nixlore.dev>
In-Reply-To: <65092.rc305577280@nixpkgs.nixlore.dev>
References: <65092@nixpkgs.nixlore.dev> <65092.rc305577280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65092#discussion_r305589952
X-GitHub-Login: anderslundstedt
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

Sure, if there is a use case for supplying username and password to spotifyd? I use spotifyd as a Spotify Connect client (server?) which I can control from any Spotify client on my network (no matter who is logged in on that Spotify client). For this I do not need to supply username and password to spotifyd. Per the official repo https://github.com/Spotifyd/spotifyd#d-bus-mpris one can control spotifyd via "D-Bus MPRIS" but this feature is experimental and needs to be enabled before compilation. Are there other use cases I am ignorant of? Or perhaps things are not always as easy in my use case as they are for me?
