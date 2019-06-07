From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: init at 0.5.2
Date: Fri, 07 Jun 2019 21:30:20 +0000
Message-ID: <62744.rc291760935@nixpkgs.nixlore.dev>
In-Reply-To: <62744.patch.699d695ec937@nixpkgs.nixlore.dev>
References: <62744@nixpkgs.nixlore.dev> <62744.patch.699d695ec937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62744#discussion_r291760935
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-discord.nix b/nixos/modules/services/misc/matrix-appservice-discord.nix
> @@ -0,0 +1,118 @@
> [...]
> +          File containing environment variables to be passed to the matrix-appservice-discord service,
> +          in which secret tokens can be specified securely.
> +        '';
> +      };
> +
> +      homeserverService = mkOption {
> +        type = types.string;
> +        default = "matrix-synapse.service";

It's theoretically possible to host the bridge on a different server. In such a case `matrix-synapse.service` isn't available anymore, so it should be possible to set `null` here.
