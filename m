From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables module: Add new module for nftables firewall settings
Date: Thu, 20 Oct 2016 20:55:12 +0000
Message-ID: <18842.rc84374006@nixpkgs.nixlore.dev>
In-Reply-To: <18842.patch.05ce7f1dec26@nixpkgs.nixlore.dev>
References: <18842@nixpkgs.nixlore.dev> <18842.patch.05ce7f1dec26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18842#discussion_r84374006
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -0,0 +1,168 @@
> [...]
> +      default = pkgs.writeTextFile {
> +        name = "nftables-rules";
> +        text = cfg.ruleset;
> +      };
> +      description =
> +        ''
> +          The ruleset file to be used with nftables.  Should be in a format that
> +          can be loaded using "/bin/nft -f".  The ruleset is updated atomically.

We should change these path descriptions somehow, since `/bin/nft` will not be a thing.
