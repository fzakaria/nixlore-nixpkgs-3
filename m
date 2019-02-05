From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Tue, 05 Feb 2019 00:08:41 +0000
Message-ID: <55179.rc253696225@nixpkgs.nixlore.dev>
In-Reply-To: <55179.rc253694385@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev> <55179.rc253694385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179#discussion_r253696225
X-GitHub-Login: benley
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

There are a number of options: https://docs.docker.com/engine/reference/run/#logging-drivers---log-driver

I considered enumerating them but it seems likely that Docker will add more of them without us noticing, and we'll have to manually update the list each time.  What do you think?
