From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slurm: add slurmdbd, run daemons as user
Date: Tue, 30 Oct 2018 18:39:20 +0000
Message-ID: <49348.rc229436455@nixpkgs.nixlore.dev>
In-Reply-To: <49348.patch.b388beeca3a3@nixpkgs.nixlore.dev>
References: <49348@nixpkgs.nixlore.dev> <49348.patch.b388beeca3a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49348#discussion_r229436455
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -220,12 +276,22 @@ in
> [...]
>      environment.systemPackages = [ wrappedSlurm ];
>  
>      services.munge.enable = mkDefault true;
>  
> +    # use a static uid as default to ensure it is the same on all nodes
> +    users.users.slurm = mkIf (cfg.user == defaultUser) {
> +      name = defaultUser;
> +      group = "slurm";

you need to explicitly create the group with the reserved gid, as seen in these error messages from the slurm test:
```
node2# warning: user ‘slurm’ has unknown group ‘slurm’
node3# warning: user ‘slurm’ has unknown group ‘slurm’

```
