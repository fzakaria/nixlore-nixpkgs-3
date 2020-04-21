From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Tue, 21 Apr 2020 17:01:08 +0000
Message-ID: <66415.rc412330837@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.7221585f89c7@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.7221585f89c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r412330837
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/deliantra-server.nix b/nixos/modules/services/games/deliantra-server.nix
> @@ -0,0 +1,153 @@
> [...]
> +      description = ''
> +        If enabled, the Deliantra game server will be started at boot.
> +      '';
> +    };
> +
> +    dataDir = mkOption {
> +      type = types.str;
> +      default = "${pkgs.deliantra-data}";

Also add `defaultText` here.
