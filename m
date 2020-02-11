From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] HPC improvements
Date: Tue, 11 Feb 2020 10:33:40 +0000
Message-ID: <79771.rc377552555@nixpkgs.nixlore.dev>
In-Reply-To: <79771.rc377514402@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev> <79771.rc377514402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771#discussion_r377552555
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -355,6 +355,7 @@ in
>          ExecStart = "${wrappedSlurm}/bin/slurmd";
>          PIDFile = "/run/slurmd.pid";
>          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        LimitMEMLOCK = "infinity";

This fixed the issue of slurm not being able to use mpirun, while it worked in a shell. I'll try again to see if i've messed up my testing.
