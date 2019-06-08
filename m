From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: init at 0.5.2
Date: Sat, 08 Jun 2019 18:16:48 +0000
Message-ID: <62744.rc291815180@nixpkgs.nixlore.dev>
In-Reply-To: <62744.rc291760690@nixpkgs.nixlore.dev>
References: <62744@nixpkgs.nixlore.dev> <62744.rc291760690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62744#discussion_r291815180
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

You're right. The reason can be found in [`nixos/modules/system/boot/systemd-lib.nix`](https://github.com/NixOS/nixpkgs/blob/70de27bbb4758038e5b87f725d964eefda4898e1/nixos/modules/system/boot/systemd-lib.nix#L107): each value from `serviceConfig` will be converted to a string using `toString` before substituting it with `${}` into the config string.

I didn't know about the `toString` step here, so it's perfectly fine to use `nullOr path` :+1:
