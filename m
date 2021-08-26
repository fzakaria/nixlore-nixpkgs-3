From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Thu, 26 Aug 2021 12:07:12 +0000
Message-ID: <66415.rc696565340@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.978e73e5f4a5@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.978e73e5f4a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r696565340
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/crossfire-server.nix b/nixos/modules/services/games/crossfire-server.nix
> @@ -0,0 +1,121 @@
> [...]
> +        and the like. If you plan to edit the data on the live server (rather
> +        than overlaying the crossfire-maps and crossfire-arch packages and
> +        nixos-rebuilding), point this somewhere read-write and copy the data
> +        there before starting the server.
> +      '';
> +    };
> +
> +    runtimeDir = mkOption {

As a sysadmin `runtimeDir` implies non persistent data to me - I think `/run`. Maybe you could rename this to `stateDir` instead. I think it might make sense to set the `default` value to `/var/lib/crossfire` as well.
