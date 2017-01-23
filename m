From: "bflyblue" <bflyblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Factorio update
Date: Mon, 23 Jan 2017 17:43:57 +0000
Message-ID: <22032.rc97374361@nixpkgs.nixlore.dev>
In-Reply-To: <22032.rc97341625@nixpkgs.nixlore.dev>
References: <22032@nixpkgs.nixlore.dev> <22032.rc97341625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22032#discussion_r97374361
X-GitHub-Login: bflyblue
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

That's a good question, I wasn't sure which is preferable. Does anyone know if it would be desirable for a server to authenticate using different credentials to a player?
