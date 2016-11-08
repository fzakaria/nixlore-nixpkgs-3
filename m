From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata service: init
Date: Tue, 08 Nov 2016 22:30:32 +0000
Message-ID: <20183.rc87098909@nixpkgs.nixlore.dev>
In-Reply-To: <20183.patch.2715222f0cca@nixpkgs.nixlore.dev>
References: <20183@nixpkgs.nixlore.dev> <20183.patch.2715222f0cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20183#discussion_r87098909
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -0,0 +1,77 @@
> [...]
> +        }
> +        chmod 750 ${dir}
> +        chown -R ${cfg.user}:${cfg.group} ${dir}
> +        '') [ "/var/cache/netdata"
> +              "/var/log/netdata"
> +              "/var/lib/netdata" ]);
> +      serviceConfig = {
> +        Type = "simple";

`Type = "simple"` is the default.
