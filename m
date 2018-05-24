From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/slurm: fix default module parameters, update documenation
Date: Thu, 24 May 2018 14:58:17 +0000
Message-ID: <41016.rc190619472@nixpkgs.nixlore.dev>
In-Reply-To: <41016.rc190606522@nixpkgs.nixlore.dev>
References: <41016@nixpkgs.nixlore.dev> <41016.rc190606522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41016#discussion_r190619472
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -150,6 +169,8 @@ in
>  
>      environment.systemPackages = [ wrappedSlurm ];
>  
> +    services.munge.enable = true;

You can run `slurm` without `munge` by turning off the authentication via `extraConfig`.
If you do not set `services.munge.enable=false` explicitly in that case, then this will result in the `munged.service` to fail on startup (given that no `service.munge.password` was provided).
I am not sure that this would really result in a breakage of an existing installation.
The way the `slurm` module is coded now `munge` is assumed to be there:
the `slurmctld.service` specifies `requires = [ "munged.service" ]`.
Munge is practially "hardcoded" into the nixos module already.
