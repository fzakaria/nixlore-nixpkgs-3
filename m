From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Sun, 26 May 2019 14:32:18 +0000
Message-ID: <58552.rc287600594@nixpkgs.nixlore.dev>
In-Reply-To: <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r287600594
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -5,8 +5,32 @@ with lib;
> [...]
>  
> +  listToRange = (x: { from = elemAt x 0; to = elemAt x 1; } );
> +
> +  configDir = "${cfg.dataDir}/.config/deluge";
> +  configFile = pkgs.writeText "core.conf" (builtins.toJSON cfg.config);
> +  declarativeLockFile = "${configDir}/.declarative";
> +
> +  preStart = (if cfg.declarative then ''

Something minor here too: The parentheses around the whole expression can be dropped.
