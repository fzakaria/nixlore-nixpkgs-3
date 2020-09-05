From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/terraria: allow dataDir to be configured
Date: Sat, 05 Sep 2020 20:27:07 +0000
Message-ID: <89033.rc483985244@nixpkgs.nixlore.dev>
In-Reply-To: <89033.patch.56d6eccc0d85@nixpkgs.nixlore.dev>
References: <89033@nixpkgs.nixlore.dev> <89033.patch.56d6eccc0d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89033#discussion_r483985244
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/terraria.nix b/nixos/modules/services/games/terraria.nix
> @@ -111,13 +111,19 @@ in
>          default     = false;
>          description = "Disables automatic Universal Plug and Play.";
>        };
> +      dataDir = mkOption {
> +        type        = types.str;
> +        default     = "/var/lib/terraria";
> +        example     = "/srv/terraria";
> +        description = "Home directory for terraria.";

```suggestion
        description = "Path to variable state data directory for terraria.";
```
