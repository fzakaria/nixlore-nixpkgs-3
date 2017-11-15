From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-surfboard-exporter: init at 2.0.0
Date: Wed, 15 Nov 2017 12:41:34 +0000
Message-ID: <31645.rc151114586@nixpkgs.nixlore.dev>
In-Reply-To: <31645@nixpkgs.nixlore.dev>
References: <31645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31645#discussion_r151114586
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/surfboard-exporter.nix b/nixos/modules/services/monitoring/prometheus/surfboard-exporter.nix
> @@ -0,0 +1,65 @@
> [...]
> +    networking.firewall.allowedTCPPorts = optional cfg.openFirewall cfg.port;
> +
> +    systemd.services.prometheus-surfboard-exporter = {
> +      description = "Prometheus exporter for surfboard cable modem";
> +      unitConfig.Documentation = "https://github.com/ipstatic/surfboard_exporter";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        User = "nobody";

The following should also work here then:

```
DynamicUser = "yes";
```

instead of "nobody".
