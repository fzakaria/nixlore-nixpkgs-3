From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/slurm: Improve slurm configuration options and features.
Date: Sat, 02 Jun 2018 11:25:33 +0000
Message-ID: <41377.rc192557376@nixpkgs.nixlore.dev>
In-Reply-To: <41377.rc192556346@nixpkgs.nixlore.dev>
References: <41377@nixpkgs.nixlore.dev> <41377.rc192556346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41377#discussion_r192557376
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -142,7 +186,7 @@ in
>        wrappedSlurm = pkgs.stdenv.mkDerivation {
>          name = "wrappedSlurm";
>  
> -        propagatedBuildInputs = [ cfg.package configFile ];
> +        propagatedBuildInputs = [ cfg.package etcSlurm ];

The `buildEnv` builder adds packages declared in `propagatedUserEnvPkgs` to the resulting env, so it should work as if you had added the underlying slurm package to system packages with lower priority (than the wrapper).
