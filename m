From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arangodb: Add arangodb as a NixOS service
Date: Wed, 09 May 2018 22:03:37 +0000
Message-ID: <40167.rc187189367@nixpkgs.nixlore.dev>
In-Reply-To: <40167.patch.29c020286a90@nixpkgs.nixlore.dev>
References: <40167@nixpkgs.nixlore.dev> <40167.patch.29c020286a90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40167#discussion_r187189367
X-GitHub-Login: emmanuelrosa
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

You shouldn't need to add the `arangodb` package system wide. See comment below...
