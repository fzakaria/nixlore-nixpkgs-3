From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/slurm: fix default module parameters, update documenation
Date: Thu, 24 May 2018 14:25:50 +0000
Message-ID: <41016.rc190606522@nixpkgs.nixlore.dev>
In-Reply-To: <41016.patch.fb7428c50613@nixpkgs.nixlore.dev>
References: <41016@nixpkgs.nixlore.dev> <41016.patch.fb7428c50613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41016#discussion_r190606522
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -150,6 +169,8 @@ in
>  
>      environment.systemPackages = [ wrappedSlurm ];
>  
> +    services.munge.enable = true;

Should it be possible to use `slurm` without `munge` ? If yes, please change the value to `mkDefault true` so users can easily override it in their config.

> However, you need to provide a key file to the munge module to make it work.

Can this change break existing configs that use `slurm` without  `munge` ? If yes, that should be documented in the release notes.
