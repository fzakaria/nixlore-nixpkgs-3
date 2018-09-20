From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Thu, 20 Sep 2018 17:17:09 +0000
Message-ID: <45412.rc219247953@nixpkgs.nixlore.dev>
In-Reply-To: <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r219247953
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -4,6 +4,68 @@ with lib;
> [...]
> +  };
> +
> +  mergedServerProperties = lib.zipAttrsWith (name: values: (lib.last values)) [defaultServerProperties cfg.serverProperties];
> +
> +  boolToString = (v: if v then "true" else "false");
> +  cfgToString = (v: if (builtins.isBool v) then (boolToString v) else (toString v));
> +  serverPropertiesFile = pkgs.writeText "server.properties" (''
> +    # server.properties manager by NixOS configuration

Typo `manager` -> `managed`
