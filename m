From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Sat, 28 Aug 2021 12:22:36 +0000
Message-ID: <66415.rc697863271@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.978e73e5f4a5@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.978e73e5f4a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r697863271
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/crossfire-server.nix b/nixos/modules/services/games/crossfire-server.nix
> @@ -0,0 +1,177 @@
> [...]
> +
> +    stateDir = mkOption {
> +      type = types.str;
> +      default = "/var/lib/crossfire";
> +      description = ''
> +        Where to store runtime data (save files, persistent items, etc).
> +
> +        If left at the default, this will be automatically created the first

It's actually **every** time the server starts.
