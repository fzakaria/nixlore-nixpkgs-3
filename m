From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slurm: add slurmdbd, run daemons as user
Date: Tue, 30 Oct 2018 15:46:56 +0000
Message-ID: <49348.rc229364326@nixpkgs.nixlore.dev>
In-Reply-To: <49348.patch.b388beeca3a3@nixpkgs.nixlore.dev>
References: <49348@nixpkgs.nixlore.dev> <49348.patch.b388beeca3a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49348#discussion_r229364326
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -226,6 +250,13 @@ in
>  
>      services.munge.enable = mkDefault true;
>  
> +    # use a static uid as default to ensure it is the same on all nodes
> +    users.users.slurm = mkIf (cfg.user == defaultUser) {
> +      name = defaultUser;
> +      group = "nogroup";

I think it would be better to use the dedicated `slurm` group. `nogroup` is shared by other users, which may result in unwanted access rights.
