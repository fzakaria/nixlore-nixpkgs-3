From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slurm: add slurmdbd, run daemons as user
Date: Tue, 30 Oct 2018 18:15:10 +0000
Message-ID: <49348.rc229427106@nixpkgs.nixlore.dev>
In-Reply-To: <49348.rc229364676@nixpkgs.nixlore.dev>
References: <49348@nixpkgs.nixlore.dev> <49348.rc229364676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49348#discussion_r229427106
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -261,6 +292,11 @@ in
>          PIDFile = "/run/slurmctld.pid";
>          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
>        };
> +
> +      preStart = ''
> +        mkdir -p ${cfg.stateSaveLocation}
> +        chown -R ${cfg.user}:root ${cfg.stateSaveLocation}

resolved
