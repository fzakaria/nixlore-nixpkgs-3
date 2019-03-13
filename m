From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Wed, 13 Mar 2019 01:08:00 +0000
Message-ID: <55179.rc264942696@nixpkgs.nixlore.dev>
In-Reply-To: <55179.rc264937664@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev> <55179.rc264937664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179#discussion_r264942696
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -0,0 +1,217 @@
> [...]
> +
> +  options.docker-containers = mkOption {
> +    default = {};
> +    type = types.attrsOf (types.submodule dockerContainer);
> +    description = "Docker containers to run as systemd services.";
> +  };
> +
> +  config = {

oh my, good catch.  As for running in nixos declarative containers: it looks like it is theoretically possible to run a Docker daemon inside of systemd-nspawn containers (which is what powers nixos containers, right?).  Is that a thing we should pursue at some point?

https://wiki.archlinux.org/index.php/systemd-nspawn#Run_docker_in_systemd-nspawn
