From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add spotifyd package and service
Date: Sat, 20 Jul 2019 22:52:25 +0000
Message-ID: <65092.rc305595945@nixpkgs.nixlore.dev>
In-Reply-To: <65092.rc305595412@nixpkgs.nixlore.dev>
References: <65092@nixpkgs.nixlore.dev> <65092.rc305595412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65092#discussion_r305595945
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.spotifyd = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" "sound.target" ];
> +      description = "spotifyd, a Spotify playing daemon";
> +      serviceConfig = {
> +        ExecStart = "${pkgs.spotifyd}/bin/spotifyd --no-daemon --cache_path /var/lib/spotifyd --config ${spotifydConf}";

Done.
