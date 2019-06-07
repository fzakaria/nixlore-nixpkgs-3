From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: init at 0.5.2
Date: Fri, 07 Jun 2019 21:29:17 +0000
Message-ID: <62744.rc291760690@nixpkgs.nixlore.dev>
In-Reply-To: <62744.patch.699d695ec937@nixpkgs.nixlore.dev>
References: <62744@nixpkgs.nixlore.dev> <62744.patch.699d695ec937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62744#discussion_r291760690
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-discord.nix b/nixos/modules/services/misc/matrix-appservice-discord.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +          Secret tokens should be specified using <option>environmentFile</option>
> +          instead of this world-readable attribute set.
> +        '';
> +      };
> +
> +      environmentFile = mkOption {
> +        type = types.nullOr types.path;

<del>Is there any reason to not use an attribute set to represent the environment variables? This makes it easier to edit the environment from multiple modules.</del>

EDIT: This might be a bad idea actually as it should be possible to have environment files outside of the store (to avoid that secrets are world-readable on a machine). However you should do `either (path str)` to avoid that the file will be copied to the store (which is the case when using Nix paths).
