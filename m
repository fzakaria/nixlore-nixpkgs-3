From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: init at 0.5.2
Date: Fri, 07 Jun 2019 21:33:14 +0000
Message-ID: <62744.rc291761541@nixpkgs.nixlore.dev>
In-Reply-To: <62744.patch.699d695ec937@nixpkgs.nixlore.dev>
References: <62744@nixpkgs.nixlore.dev> <62744.patch.699d695ec937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62744#discussion_r291761541
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-discord.nix b/nixos/modules/services/misc/matrix-appservice-discord.nix
> @@ -0,0 +1,118 @@
> [...]
> +  };
> +
> +  config = let
> +    cfg = config.services.matrix-appservice-discord;
> +    appDir = "${pkgs.nodePackages.matrix-appservice-discord}/lib/node_modules/matrix-appservice-discord";
> +    configJSON = pkgs.writeText "matrix-appservice-discord-config.json" (builtins.toJSON cfg.config);
> +    configYAML = pkgs.runCommand "matrix-appservice-discord-config.yaml" { preferLocalBuild = true; } ''
> +      ${pkgs.remarshal}/bin/json2yaml -i ${configJSON} -o $out

Is this one of the tools that are unable to properly parse JSON files? Otherwise I'd skip that step :)
