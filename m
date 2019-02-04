From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Mon, 04 Feb 2019 18:57:37 +0000
Message-ID: <55179.rc253598845@nixpkgs.nixlore.dev>
In-Reply-To: <55179.rc253410037@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev> <55179.rc253410037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179#discussion_r253598845
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  options.docker-containers = mkOption {
> +    default = {};
> +    type = types.attrsOf (types.submodule dockerContainer);
> +    description = "Docker containers to run.";
> +  };
> +
> +  config = {

Fixing! (actually `virtualisation.docker.enable = true`)
