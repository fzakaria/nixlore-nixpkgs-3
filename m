From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: init at 0.5.2
Date: Fri, 07 Jun 2019 23:41:33 +0000
Message-ID: <62744.rc291782366@nixpkgs.nixlore.dev>
In-Reply-To: <62744.rc291760690@nixpkgs.nixlore.dev>
References: <62744@nixpkgs.nixlore.dev> <62744.rc291760690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62744#discussion_r291782366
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

Actually, I'm not sure whether I understand correctly.
Is `either (path str)` preventing the copy into the store, even if the user specifies a `path`?
If not, maybe should we simply put `type = nullOr string` instead.
