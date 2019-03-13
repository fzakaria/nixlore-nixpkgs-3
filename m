From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Wed, 13 Mar 2019 01:32:17 +0000
Message-ID: <55179.rc264946596@nixpkgs.nixlore.dev>
In-Reply-To: <55179.rc264937664@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev> <55179.rc264937664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179#discussion_r264946596
X-GitHub-Login: danbst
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

I've tried recently to bind mount `/sys/fs/cgroup` in nspawn container, and it didn't even boot container. But the link you provided suggest some more fixes, so maybe it's even possible. Alright, let's hope somebody can do this!
