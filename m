From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-containers: Rename to virtualisation.oci-containers.containers
Date: Thu, 30 Apr 2020 15:38:47 +0000
Message-ID: <85933.rc418103576@nixpkgs.nixlore.dev>
In-Reply-To: <85933.patch.2f7747526cc8@nixpkgs.nixlore.dev>
References: <85933@nixpkgs.nixlore.dev> <85933.patch.2f7747526cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85933#discussion_r418103576
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -205,24 +208,27 @@ let
> [...]
> +        ${cfg.backend} load -i ${container.imageFile}
>          ''}
>        '';
> -    postStop = "docker rm -f ${name} || true";
> -        
> +    postStop = "${cfg.backend} rm -f ${name} || true";
> +
>      serviceConfig = {

In the case of `podman`, do we need to set `environment = config.networking.proxy.envVars` here too?

For the docker backend, this unit only does IPC with the daemon (and the daemon has this already set properly), but for podman, it needs to inherit system-wide proxy servers IIRC.
