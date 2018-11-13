From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Tue, 13 Nov 2018 22:49:40 +0000
Message-ID: <45412.rc233253649@nixpkgs.nixlore.dev>
In-Reply-To: <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r233253649
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -4,6 +4,37 @@ with lib;
> [...]
> +  # these are the minimum required for opening correct ports
> +  defaultServerProperties = {
> +    enable-query = false;
> +    enable-rcon = false;
> +    "query.port" = 25565;
> +    "rcon.port" = 25575;
> +    server-port = 25565;
> +  };

As mentioned previously, you should put these in the `config` section. Something like this to be exact:

```nix
services.minecraft-server.serverProperties = {
  enable-query = mkDefault false;
  enable-rcon = mkDefault false;
  "query.port" = mkDefault 25565;
  "rcon.port" = mkDefault 25575;
  server-port = mkDefault 25565;
};
```

Then you can remove the manual merging below and use `cfg.serverProperties` directly, which will have everything merged already.
