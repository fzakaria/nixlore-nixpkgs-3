From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] HPC improvements
Date: Tue, 11 Feb 2020 09:18:06 +0000
Message-ID: <79771.rc377514402@nixpkgs.nixlore.dev>
In-Reply-To: <79771.patch.d92d98acc2d7@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev> <79771.patch.d92d98acc2d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771#discussion_r377514402
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -355,6 +355,7 @@ in
>          ExecStart = "${wrappedSlurm}/bin/slurmd";
>          PIDFile = "/run/slurmd.pid";
>          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        LimitMEMLOCK = "infinity";

Why is this necessary?
