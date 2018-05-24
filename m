From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/slurm: fix default module parameters, update documenation
Date: Thu, 24 May 2018 09:31:35 +0000
Message-ID: <41016.rc190521712@nixpkgs.nixlore.dev>
In-Reply-To: <41016.rc190521239@nixpkgs.nixlore.dev>
References: <41016@nixpkgs.nixlore.dev> <41016.rc190521239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41016#discussion_r190521712
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -31,12 +32,20 @@ in
> [...]
> +        enable = mkOption {
> +          type = types.bool;
> +          default = false;
> +          description = ''
> +            Wether to enable the slurm control daemon.
> +            Note that the standard authentication method is "munge".
> +            The "munge" service needs to be setup up in order for
> +            slurm to work properly (see <literal>services.munge<literal>).

That would be a good idea. However, you need to provide a key file to the munge module to make it work.
