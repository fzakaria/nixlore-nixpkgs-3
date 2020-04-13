From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus/alertmanager: implement HA clustering support
Date: Mon, 13 Apr 2020 19:12:53 +0000
Message-ID: <85165.rc407661548@nixpkgs.nixlore.dev>
In-Reply-To: <85165.patch.e484ca3d9b34@nixpkgs.nixlore.dev>
References: <85165@nixpkgs.nixlore.dev> <85165.patch.e484ca3d9b34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85165#discussion_r407661548
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
> @@ -21,6 +21,8 @@ let
>      "--config.file /tmp/alert-manager-substituted.yaml"
>      "--web.listen-address ${cfg.listenAddress}:${toString cfg.port}"
>      "--log.level ${cfg.logLevel}"
> +    "--storage.path /var/lib/alertmanager"
> +    (toString (map (peer: "--cluster.peer ${peer}:9094") cfg.clusterPeers))

The port is commonly the same?
