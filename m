From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slurm: add slurmdbd, run daemons as user
Date: Tue, 30 Oct 2018 15:47:49 +0000
Message-ID: <49348.rc229364676@nixpkgs.nixlore.dev>
In-Reply-To: <49348.patch.b388beeca3a3@nixpkgs.nixlore.dev>
References: <49348@nixpkgs.nixlore.dev> <49348.patch.b388beeca3a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49348#discussion_r229364676
X-GitHub-Login: xeji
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

Why is it necessary to use group `root` here? It would be more consistent to use group `slurm`, see comment above.
