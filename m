From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prometheus alertmanager module
Date: Tue, 20 Sep 2016 17:21:03 +0000
Message-ID: <18770.rc79665108@nixpkgs.nixlore.dev>
In-Reply-To: <18770.rc79585269@nixpkgs.nixlore.dev>
References: <18770@nixpkgs.nixlore.dev> <18770.rc79585269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18770#discussion_r79665108
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
> @@ -0,0 +1,115 @@
> [...]
> +      '';
> +
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;
> +        Restart  = "always";
> +        PrivateTmp = true;
> +        WorkingDirectory = "/tmp";

Alertmanager definitely does some reloading on SIGHUP according to the source code, but not sure if this is useful for NixOS because when we change the config the service will be restarted instead of reloaded because the systemd unit will change (as the store path of the config changes). However, if alertmanager does other stuff when reloading, this is useful. So let's add that to have that option.
