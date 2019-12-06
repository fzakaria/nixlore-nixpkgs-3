From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Fri, 06 Dec 2019 12:18:12 +0000
Message-ID: <75047.rc354806344@nixpkgs.nixlore.dev>
In-Reply-To: <75047.rc354614089@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.rc354614089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r354806344
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/trilium.nix b/nixos/modules/services/web-apps/trilium.nix
> @@ -0,0 +1,102 @@
> [...]
> +      group = "trilium";
> +      home = cfg.dataDir;
> +      isSystemUser = true;
> +    };
> +
> +    systemd.services = {
> +      trilium-server-setup = let 
> +        configIni = pkgs.writeText "trilium-config.ini" ''

All remaining options concern https which I left out because it is so easy to just configure SSL offloading via nginx/caddy/etc. on NixOS that I didn't think anyone would bother, but I'm happy to add those if requested.

As for the flexibility argument, I agree that RFC 42 will give us that and I am absolutely in favor of adding it's implications to this module. I think however that a lot is still missing and compatibility depends highly on how the actual structure and semantics of the resulting types, especially how hierarchies are going to be represented. Since the configuration file in this case is INI format, there are probably close to a million opinions as to how that could go.

I'd propose filing a bug for this blocked RFC 42 that I'll happily tackle once that's formalized.
