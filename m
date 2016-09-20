From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prometheus alertmanager module
Date: Tue, 20 Sep 2016 11:01:41 +0000
Message-ID: <18770.rc79585269@nixpkgs.nixlore.dev>
In-Reply-To: <18770.patch.fdded2c55463@nixpkgs.nixlore.dev>
References: <18770@nixpkgs.nixlore.dev> <18770.patch.fdded2c55463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18770#discussion_r79585269
X-GitHub-Login: teh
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

Do we need the same thing as in node exporter: `ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";` ?

I'm not sure why debian does that so I'm OK without it
