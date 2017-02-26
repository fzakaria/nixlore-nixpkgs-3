From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables module: Add new module for nftables firewall settings
Date: Sun, 26 Feb 2017 13:14:08 +0000
Message-ID: <18842.rc103104387@nixpkgs.nixlore.dev>
In-Reply-To: <18842.patch.05ce7f1dec26@nixpkgs.nixlore.dev>
References: <18842@nixpkgs.nixlore.dev> <18842.patch.05ce7f1dec26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18842#discussion_r103104387
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -0,0 +1,173 @@
> [...]
> +            
> +            # Allow anything in.
> +            chain output {
> +              type filter hook output priority 0;
> +              ct state invalid reject
> +              ct state {established, related} accept
> +              oifname lo accept
> +              accept

We accept everything (that hasn't an `invalid` conntrack state) anyway.
