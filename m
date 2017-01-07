From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoip-updater: new service
Date: Sat, 07 Jan 2017 12:49:19 +0000
Message-ID: <16027.rc95057868@nixpkgs.nixlore.dev>
In-Reply-To: <16027.rc95057395@nixpkgs.nixlore.dev>
References: <16027@nixpkgs.nixlore.dev> <16027.rc95057395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16027#discussion_r95057868
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/geoip-databases.nix b/nixos/modules/services/misc/geoip-databases.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd.timers.geoip-updater =
> +      { description = "GeoIP Updater Service Timer";
> +        partOf      = [ "geoip-updater.service" ];
> +        wantedBy    = [ "timers.target" ];
> +        timerConfig.OnCalendar = cfg.interval;

Good idea. I added RandomizedDelaySec=3600.
