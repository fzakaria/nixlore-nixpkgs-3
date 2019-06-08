From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: init at 0.5.2
Date: Sat, 08 Jun 2019 00:40:39 +0000
Message-ID: <62744.rc291787502@nixpkgs.nixlore.dev>
In-Reply-To: <62744.rc291760690@nixpkgs.nixlore.dev>
References: <62744@nixpkgs.nixlore.dev> <62744.rc291760690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62744#discussion_r291787502
X-GitHub-Login: pacien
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

Apparently, a `path` is copied in the nix store when it's used in `${}`.
This is not the case when passed to `EnvironmentFile` in `serviceConfig`.
For typing, I suggest that we leave it as `type = nullOr path`.
