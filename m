From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: init at 0.5.2
Date: Fri, 07 Jun 2019 21:28:42 +0000
Message-ID: <62744.rc291760535@nixpkgs.nixlore.dev>
In-Reply-To: <62744.patch.699d695ec937@nixpkgs.nixlore.dev>
References: <62744@nixpkgs.nixlore.dev> <62744.patch.699d695ec937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62744#discussion_r291760535
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-discord.nix b/nixos/modules/services/misc/matrix-appservice-discord.nix
> @@ -0,0 +1,118 @@
> [...]
> +        '';
> +      };
> +
> +      environmentFile = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        example = ''
> +          APPSERVICE_DISCORD_AUTH_CLIENT_I_D="12345"

It might be better to provide either a path or an expression which uses `pkgs.writeText` to generate the environment file as example rather than the contents of such an environment file. IMHO this might be a bit misleading.
