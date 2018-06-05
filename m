From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small improvements to the docker registry module
Date: Tue, 05 Jun 2018 09:53:59 +0000
Message-ID: <41478.rc193013296@nixpkgs.nixlore.dev>
In-Reply-To: <41478.patch.c4fd2b7318c7@nixpkgs.nixlore.dev>
References: <41478@nixpkgs.nixlore.dev> <41478.patch.c4fd2b7318c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41478#discussion_r193013296
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/docker-registry.nix b/nixos/modules/services/misc/docker-registry.nix
> @@ -119,6 +119,7 @@ in {
>  
>        serviceConfig = {
>          User = "docker-registry";
> +        AmbientCapabilities = "cap_net_bind_service";

This is only needed if ```cfg.port < 1024``` so please add a ```mkIf``` for that.
