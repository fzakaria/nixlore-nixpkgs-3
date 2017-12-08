From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Shiny Server package, module and test
Date: Fri, 08 Dec 2017 01:40:24 +0000
Message-ID: <31872.rc155687361@nixpkgs.nixlore.dev>
In-Reply-To: <31872.patch.5a794a4abc79@nixpkgs.nixlore.dev>
References: <31872@nixpkgs.nixlore.dev> <31872.patch.5a794a4abc79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31872#discussion_r155687361
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiny-server.nix b/nixos/modules/services/web-apps/shiny-server.nix
> @@ -0,0 +1,129 @@
> [...]
> +        };
> +        '';
> +        description = "Shiny Server package";
> +      };
> +
> +      extraPackages = mkOption {
> +        default = [];
> +        example = ''with pkgs.rPackages; [ ggplot2 data_table ];'';

I think you want `example = literalExample " ...`
