From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slurm: add slurmdbd, run daemons as user
Date: Tue, 30 Oct 2018 18:14:38 +0000
Message-ID: <49348.rc229426889@nixpkgs.nixlore.dev>
In-Reply-To: <49348.rc229364326@nixpkgs.nixlore.dev>
References: <49348@nixpkgs.nixlore.dev> <49348.rc229364326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49348#discussion_r229426889
X-GitHub-Login: markuskowa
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

Thanks for spotting that! It's now consistently set to group slurm.
