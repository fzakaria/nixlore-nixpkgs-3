From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: support 0750 for data directory
Date: Wed, 24 Jul 2019 05:31:57 +0000
Message-ID: <65245.rc306632893@nixpkgs.nixlore.dev>
In-Reply-To: <65245.patch.84535e0a47bf@nixpkgs.nixlore.dev>
References: <65245@nixpkgs.nixlore.dev> <65245.patch.84535e0a47bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65245#discussion_r306632893
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -80,6 +82,23 @@ in
> [...]
> +      groupAccess = mkOption {
> +        type = types.bool;
> +        default = false;
> +        example = true;
> +        description = ''
> +          Allow read access for group (0750 mask for data directory).
> +          Supported only for PostgreSQL 11+. PostgreSQL 10 and lower doesn't
> +          support starting server with 0750 mask, but a workaround like

IMHO, we shouldn't encourage such hacks in the official documentation.
This workaround for PostgreSQL <= 10 should probably go on the wiki instead.
