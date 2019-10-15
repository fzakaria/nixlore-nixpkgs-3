From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pppd: init
Date: Tue, 15 Oct 2019 15:39:11 +0000
Message-ID: <71105.rc335030089@nixpkgs.nixlore.dev>
In-Reply-To: <71105.rc334843671@nixpkgs.nixlore.dev>
References: <71105@nixpkgs.nixlore.dev> <71105.rc334843671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71105#discussion_r335030089
X-GitHub-Login: danderson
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

Good call! Initially I wasn't sure if I wanted pppd in systemPackages, but we decided we only care about systemd units, so this is much cleaner.

Done. Nixos test still passes, and my home internet still works.
