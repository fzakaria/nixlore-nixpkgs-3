From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] VictoriaMetrics: init at v1.32.5, add module, tests
Date: Mon, 20 Jan 2020 23:27:07 +0000
Message-ID: <78038.rc368756746@nixpkgs.nixlore.dev>
In-Reply-To: <78038.rc368756592@nixpkgs.nixlore.dev>
References: <78038@nixpkgs.nixlore.dev> <78038.rc368756592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78038#discussion_r368756746
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
> @@ -0,0 +1,63 @@
> [...]
> +      after = [ "network.target" ];
> +      serviceConfig = {
> +        Restart = "on-failure";
> +        RestartSec = 1;
> +        StartLimitBurst = 5;
> +        StateDirectory = "victoriametrics";
> +        DynamicUser = true;
> +        ExecStart = "${cfg.package}/bin/victoria-metrics -storageDataPath=/var/lib/victoriametrics -httpListenAddr ${cfg.http} -retentionPeriod ${toString cfg.retentionPeriod} ${lib.concatStringsSep " " cfg.extraOptions}";

And you can use `lib.escapeShellArgs` (which will also handle escaping) instead of `lib.concatStringsSep " "`
