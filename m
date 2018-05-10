From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arangodb: Add arangodb as a NixOS service
Date: Thu, 10 May 2018 08:56:32 +0000
Message-ID: <40167.rc187275887@nixpkgs.nixlore.dev>
In-Reply-To: <40167.rc187189367@nixpkgs.nixlore.dev>
References: <40167@nixpkgs.nixlore.dev> <40167.rc187189367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40167#discussion_r187275887
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/arangodb.nix b/nixos/modules/services/databases/arangodb.nix
> @@ -0,0 +1,67 @@
> [...]
> +      uid = config.ids.uids.arangodb;
> +      group = "arangodb";
> +      description = "ArangoDB server user";
> +    };
> +
> +    users.extraGroups.arangodb.gid = config.ids.gids.arangodb;
> +
> +    environment.systemPackages = [ pkgs.arangodb ];

Okay, I have removed it
