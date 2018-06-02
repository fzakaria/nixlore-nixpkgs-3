From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/slurm: Improve slurm configuration options and features.
Date: Sat, 02 Jun 2018 10:50:20 +0000
Message-ID: <41377.rc192556683@nixpkgs.nixlore.dev>
In-Reply-To: <41377.rc192556347@nixpkgs.nixlore.dev>
References: <41377@nixpkgs.nixlore.dev> <41377.rc192556347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41377#discussion_r192556683
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -46,7 +61,17 @@ in
> [...]
> 
> +      enableStools = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Wether to provide a slurm.conf file.
> +          Enable this option if you do not run a slurm daemon on this host
> +          (i.e. <literal>server.enable</literal> and <literal>client.enable</literal> are <literal>false</literal>)

You mean if server || client enabled then set `enableStools` default to false? That can be done, but it would have no effect.
