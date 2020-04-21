From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Tue, 21 Apr 2020 17:01:51 +0000
Message-ID: <66415.rc412331358@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.978e73e5f4a5@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.978e73e5f4a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r412331358
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/crossfire-server.nix b/nixos/modules/services/games/crossfire-server.nix
> @@ -0,0 +1,119 @@
> [...]
> +    };
> +
> +    etc = mkOption {
> +      type = types.attrsOf types.str;
> +      description = ''
> +        Text to append to the corresponding configuration files. For the format
> +        of each of these, consult the documentation in the corresponding file
> +        in ${cfg.package}/etc/.

Avoid `${cfg.package}` here to avoid manual rebuilds if the package is changes.
