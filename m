From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Thu, 20 Sep 2018 17:16:16 +0000
Message-ID: <45412.rc219247700@nixpkgs.nixlore.dev>
In-Reply-To: <45412.rc219245864@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.rc219245864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r219247700
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -4,6 +4,68 @@ with lib;
> [...]
> +    spawn-animals = true;
> +    spawn-monsters = true;
> +    spawn-npcs = true;
> +    spawn-protection = 16;
> +    use-native-transport = true;
> +    view-distance = 10;
> +    white-list = false;
> +  };

Also: Is there a problem with just not setting these defaults? Can the minecraft server handle unset values and default them itself? Because that would be preferable, because if defaults change, we wouldn't have to update them here.
