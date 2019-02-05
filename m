From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Tue, 05 Feb 2019 00:11:47 +0000
Message-ID: <55179.rc253696793@nixpkgs.nixlore.dev>
In-Reply-To: <55179.rc253695069@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev> <55179.rc253695069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179#discussion_r253696793
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -0,0 +1,148 @@
> [...]
> +            the container's logs will be visible to the `docker logs` command.
> +          '';
> +        };
> +
> +        ports = mkOption {
> +          type = with types; attrsOf str;
> +          default = {};
> +          description = "Network ports to forward from the host to this container.";

I'm kinda leaning toward making this a list of strings, similar to the `volumes` option, because the format is sufficiently complex that it's hard to fully translate to an attribute set without needing another layer of documentation.
