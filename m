From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerospike: init at 4.2.0.4
Date: Fri, 13 Jul 2018 00:18:32 +0000
Message-ID: <43428.rc202215098@nixpkgs.nixlore.dev>
In-Reply-To: <43428.patch.2d6f1f16ae36@nixpkgs.nixlore.dev>
References: <43428@nixpkgs.nixlore.dev> <43428.patch.2d6f1f16ae36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43428#discussion_r202215098
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/aerospike.nix b/nixos/modules/services/databases/aerospike.nix
> @@ -0,0 +1,155 @@
> [...]
> +
> +    users.extraUsers.aerospike = {
> +      name = "aerospike";
> +      group = "aerospike";
> +      uid = config.ids.uids.aerospike;
> +      description = "Aerospike server user";
> +    };
> +    users.extraGroups.aerospike.gid = config.ids.gids.aerospike;

@volth done PTAL.
