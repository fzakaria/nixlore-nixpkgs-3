From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pppd: init
Date: Tue, 15 Oct 2019 09:26:48 +0000
Message-ID: <71105.rc334843671@nixpkgs.nixlore.dev>
In-Reply-To: <71105.patch.997a6f6f1eee@nixpkgs.nixlore.dev>
References: <71105@nixpkgs.nixlore.dev> <71105.patch.997a6f6f1eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71105#discussion_r334843671
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
> @@ -0,0 +1,141 @@
> [...]
> +    mkSystemd = peerCfg: {
> +      "pppd-${peerCfg.name}" = {
> +        restartTriggers = [ config.environment.etc."ppp/peers/${peerCfg.name}".source ];
> +        before = [ "network.target" ];
> +        wants = [ "network.target" ];
> +        after = [ "network-pre.target" ];
> +        serviceConfig = {
> +          ExecStart = "${getBin pppd-wrapped}/sbin/pppd call ${peerCfg.name} nodetach nolog";

`pppd-wrapped` can be removed, by setting `"${peerCfg.name}".environment` - we don't use pppd-wrapped outside the systemd unit anyway.
