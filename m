From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Thu, 26 Aug 2021 12:29:09 +0000
Message-ID: <66415.rc696580880@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.7221585f89c7@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.7221585f89c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r696580880
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/deliantra-server.nix b/nixos/modules/services/games/deliantra-server.nix
> @@ -0,0 +1,154 @@
> [...]
> +        DELIANTRA_LOCALDIR="${cfg.runtimeDir}";
> +        DELIANTRA_CONFDIR="/etc/deliantra-server";
> +      };
> +
> +      serviceConfig = {
> +        ExecStart = "${pkgs.deliantra-server}/bin/deliantra-server";
> +        Restart = "always";
> +        User = "deliantra";

Regarding `Group`, same as above please.
