From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Factorio update
Date: Mon, 23 Jan 2017 15:28:59 +0000
Message-ID: <22032.rc97341625@nixpkgs.nixlore.dev>
In-Reply-To: <22032.patch.d78f684656d7@nixpkgs.nixlore.dev>
References: <22032@nixpkgs.nixlore.dev> <22032.patch.d78f684656d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22032#discussion_r97341625
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
> @@ -67,12 +92,68 @@ in
> [...]
> +      lan = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Game will be broadcast on LAN.
> +        '';
> +      };
> +      username = mkOption {

username and password are also given and used by `nixpkgs.config.factorio.username`/`password`. Should they be kept independent or merged into one or the other?
