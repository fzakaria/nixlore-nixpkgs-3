From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Mon, 04 Feb 2019 23:58:56 +0000
Message-ID: <55179.rc253694385@nixpkgs.nixlore.dev>
In-Reply-To: <55179.patch.258d05d543fb@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev> <55179.patch.258d05d543fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179#discussion_r253694385
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -0,0 +1,148 @@
> [...]
> +          example = {
> +            DATABASE_HOST = "db.example.com";
> +            DATABASE_PORT = "3306";
> +          };
> +        };
> +
> +        log-driver = mkOption {
> +          type = types.str;

If there's only the two values `"none"` and `"journald"`, then you could use `types.enum`
